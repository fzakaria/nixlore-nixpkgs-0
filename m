From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Wed, 11 Mar 2026 04:28:09 +0000
Message-ID: <490318.c4036270915@nixpkgs.nixlore.dev>
In-Reply-To: <490318@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#issuecomment-4036270915
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically, the problem here is being caused by the use of QLibrary/dlopen to make the references to some of these external dependencies optional at runtime, colliding with the way doesn't just dump everything in an impure /usr/lib.

seaching for the [BEGIN_INIT_FUNCS macro](https://github.com/qt/qtmultimedia/blob/776637efa23316c3e883b5822614077b450b858e/src/multimedia/qsymbolsresolveutils_p.h#L105) that declares these symbol-resolver intercepts, there are 5 of them:

- [src/multimedia/pipewire/qpipewire_symbolloader.cpp:18](https://github.com/qt/qtmultimedia/blob/6.10/src/multimedia/pipewire/qpipewire_symbolloader.cpp#L18)
  `BEGIN_INIT_FUNCS("pipewire-" PW_API_VERSION, "0")`
- [src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-va.cpp:23](https://github.com/qt/qtmultimedia/blob/6.10/src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-va.cpp#L23)
  `BEGIN_INIT_FUNCS("va", VA_NEEDED_SOVERSION, loggingName)`
- [src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-va-x11.cpp:10](https://github.com/qt/qtmultimedia/blob/6.10/src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-va-x11.cpp#L10)
  `BEGIN_INIT_FUNCS("va-x11", VA_X11_NEEDED_SOVERSION)`
- [src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-va-drm.cpp:10](https://github.com/qt/qtmultimedia/blob/6.10/src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-va-drm.cpp#L10)
  `BEGIN_INIT_FUNCS("va-drm", VA_DRM_NEEDED_SOVERSION)`
- [src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-ssl.cpp:63](https://github.com/qt/qtmultimedia/blob/6.10/src/plugins/multimedia/ffmpeg/symbolstubs/qffmpegsymbols-ssl.cpp#L63)
  `BEGIN_INIT_FUNCS("ssl", loadLib)`

I don't think we actually care about the ffmpeg/symbolstubs/* ones; those are for the scenario described in [FFmpeg stub libraries on Linux and Android](https://doc.qt.io/qt-6/qtmultimedia-ffmpeg-stubs.html), where a binary distribution of Qt has bundled its own patchelf'ed build of ffmpeg that refers to e.g. libQt6FFmpegStub-va.so.X instead of libva.so.X. This lets QtMultimedia be a man-in-the-middle and either delegate back to runtimes (impurely loaded with dlopen) if they are available, or to stubs that make it a runtime (rather than launch-time) error if not. But that way it can ship an ffmpeg with those features compiled in, but use them only when installed, and use other parts of those ffmpeg binaries even if libssl, libva, etc are missing.

But none of that is applicable to nix, where all dependencies are hard and pure; if compiled against the ffmpeg derivation, then /nix/store/vchl01kvlgrjmxy0acrhzw7n7dwn4hsz-qtmultimedia-6.10.1/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so has a NEEDED for /nix/store/p3h2vdzm29v8v5z3vbf56x8v24d9ry30-ffmpeg-8.0-lib/lib/libavcodec.so.62 has a NEEDED for /nix/store/pczxxiw49zz8ybi7gchk1i1f7aadgv67-libva-2.22.0/lib/libva.so.2, and none of this ever refers to the those ibQt6FFmpegStub-*.so shims. It doesn't seem like they end up included in the nix qtmultimedia outputs. Certainly the nix store's build of libavcodec.so.62.11.100 isn't going to contain any references that would try to use them, it'll reference other real derivations for its dependencies. So we don't really need to care about making the dlopens in src/plugins/multimedia/ffmpeg/symbolstubs work, they should (and seem) to be dead-stripped during linking, and will in any case never get called.

However, that isn't the case for pipewire. Here it really is the case that libQt6Multimedia.so contains code that will try to `dlopen("libpipewire-0.3.so")` at runtime. But, since didn't actually get `-lpipewire`, it didn't get those folders included in its RUNPATH. `patchelf --add-rpath ${ lib.makeLibraryPath [ pipewire ] }` seems like an OK solution to that one...

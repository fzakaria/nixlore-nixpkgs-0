From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: fix PipeWire runtime loading
Date: Sat, 03 Oct 2026 17:45:55 +0000
Message-ID: <569859.c5971800297@nixpkgs.nixlore.dev>
In-Reply-To: <569859@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859#issuecomment-5971800297
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900

This makes QtMultimedia’s native PipeWire backend usable without application-specific `LD_LIBRARY_PATH` workarounds. For Qt 6.11.2, the [upstream documentation](https://github.com/qt/qtmultimedia/blob/v6.11.2/src/multimedia/doc/src/platform-notes-linux.qdoc#L11-L14) recommends PipeWire on modern Linux distributions, with PulseAudio as the fallback. PipeWire is also required for its Wayland screen-capture backend. The patch leaves Qt’s selection logic unchanged, but makes its existing native PipeWire preference effective where the library previously failed to load.

Regarding RUNPATH: the actual `dlopen()` call is in [QtCore’s `QLibrary` implementation](https://github.com/qt/qtbase/blob/ef55f427f2c8b410d34f8a7681020a3000cf6866/src/corelib/plugin/qlibrary_unix.cpp#L205-L211). As described in [dlopen(3)](https://man7.org/linux/man-pages/man3/dlopen.3.html), the loader searches the `DT_RUNPATH` of the object making that call. Adding PipeWire to `libQt6Multimedia.so`’s RUNPATH therefore does not help this lookup. I tested that approach and it still failed to load the library; resolving its absolute path works.

With the patched build, a `QAudioSink` client processes audio stream through native PipeWire without LD_LIBRARY_PATH. Explicit PulseAudio selection and fallback when the initial PipeWire connection fails also work

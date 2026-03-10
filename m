From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Tue, 10 Mar 2026 02:08:15 +0000
Message-ID: <490318.rc2908873825@nixpkgs.nixlore.dev>
In-Reply-To: <490318.rc2839316290@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.rc2839316290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2908873825
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -67,6 +74,22 @@ qtModule {
> [...]
> +        lib.makeLibraryPath [
> +          pipewire
> +          libva
> +          openssl
> +        ]
> +      } \
> +      --add-needed "libpipewire-0.3.so.0" \
> +      --add-needed "libva.so.2" \

I'm confused by this claim that we (I assume you mean nixpkgs) don't use the ffmpeg backend - it became the default in Qt 6.5 (
https://doc.qt.io/qt-6.5/qtmultimedia-index.html#ffmpeg-as-the-default-backend), nixpkgs started building it in #271922, and that's what seems to be in use (e.g. if I open a video file in gwenview, or parole, or play music in elisa, etc, /nix/store/0d97dxdvc0k0b1qgzar9njlmg0ijxhcw-qtmultimedia-6.10.1/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so is the plugin I see loaded. And I don't think I've done anything special to force this...

To quote from the more current docs
> https://doc.qt.io/qt-6/qtmultimedia-index.html#native-backends
> The GStreamer backend is only available on Linux, and is only recommended for embedded applications

And, other than webassembly continuing to use browser-provided media acceleration, the other non-ffmpeg plugins all seem to be heading toward deprecation
> - MediaCodec on Android is deprecated as of Qt 6.8 and will be removed in the next major release
> - The Windows media backend built on top of Windows Media Foundation is deprecated as of Qt 6.10 and will be removed in the next major release.

Now, it *is* true that nixpkgs is still also building libgstreamermediaplugin.so too, but I don't think anything much is using it...

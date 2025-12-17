From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Wed, 17 Dec 2025 04:31:44 +0000
Message-ID: <471058.c3663592233@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3663592233
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be something with the wrapper.

Changed [this](https://github.com/NixOS/nixpkgs/blob/78cc2f238584412fb013ea0930c60e0fce8475a1/pkgs/applications/video/mpv/default.nix#L285) to:

```
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    set -x

    echo before first
    $out/bin/mpv --version
    echo after first

    mkdir -p $out/Applications
    cp -r mpv.app $out/Applications

    # On macOS, many things won’t work properly unless `mpv(1)` is
    # executed from the app bundle, such as spatial audio with
    # `--ao=avfoundation`. This wrapper ensures that those features
    # work reliably and also avoids shipping two copies of the entire
    # `mpv` executable.
    makeWrapper $out/Applications/mpv.app/Contents/MacOS/mpv $out/bin/mpv

    echo before second
    $out/bin/mpv --version
    echo after second
  '';
```

and I get the below output:

```
...
mpv> +++++ echo before first
mpv> before first
mpv> +++++ /nix/store/3c6q43d6w34drwkibm96lnd02frqdvrf-mpv-0.40.0/bin/mpv --version
mpv> mpv v0.40.0 Copyright © 2000-2025 mpv/MPlayer/mplayer2 projects
mpv>  built on Jan  1 1980 00:00:00
mpv> libplacebo version: v7.351.0
mpv> FFmpeg version: 8.0
mpv> FFmpeg library versions:
mpv>    libavcodec      62.11.100
mpv>    libavdevice     62.1.100
mpv>    libavfilter     11.4.100
mpv>    libavformat     62.3.100
mpv>    libavutil       60.8.100
mpv>    libswresample   6.1.100
mpv>    libswscale      9.1.100
mpv> +++++ echo after first
mpv> after first
...
mpv> +++++ echo before second
mpv> before second
mpv> +++++ /nix/store/3c6q43d6w34drwkibm96lnd02frqdvrf-mpv-0.40.0/bin/mpv --version
mpv> /nix/store/dnjd7b7v5vyd8g152ziivp2jaz56bb5l-stdenv-darwin/setup: line 291: 32065 Abort trap: 6              $out/bin/mpv --version
mpv> + exitHandler
mpv> + exitCode=134
...
```

From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Thu, 27 Nov 2025 02:20:24 +0000
Message-ID: <465340.c3583958128@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3583958128
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1  # mpvqt
nix run .#jellyfin-media-player --impure
```
some of my diffs should fix library not loaded errors on darwin
```
❯ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
user in NixMac.local in nixpkgs on  pic/jellyfin-qt6
❯ nix run .#jellyfin-media-player --impure
dyld[81341]: Library not loaded: @executable_path/../Frameworks/libmpv.2.dylib
  Referenced from: <392A3E6E-A461-33A4-A4BB-0EF501937E18> /nix/store/fy64w4cx7vfc6h9w24kb4k789njqlqr9-jellyfin-media-player-6c7a37d5e61da281e4cc4b1d51892f785e9566ad/Applications/Jellyfin Media Player.app/Contents/MacOS/.Jellyfin Media Player-wrapped
  Reason: tried: '/nix/store/fy64w4cx7vfc6h9w24kb4k789njqlqr9-jellyfin-media-player-6c7a37d5e61da281e4cc4b1d51892f785e9566ad/Applications/Jellyfin Media Player.app/Contents/Frameworks/libmpv.2.dylib' (cannot link against a main executable '/nix/store/fy64w4cx7vfc6h9w24kb4k789njqlqr9-jellyfin-media-player-6c7a37d5e61da281e4cc4b1d51892f785e9566ad/Applications/Jellyfin Media Player.app/Contents/Frameworks/libmpv.2.dylib')
zsh: abort      nix run .#jellyfin-media-player --impure
```

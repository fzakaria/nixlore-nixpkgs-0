From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Thu, 27 Nov 2025 02:13:18 +0000
Message-ID: <465340.c3583946614@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3583946614
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpvqt on nixpkgs is marked broken on darwin. it recently added mpvqt submodule https://github.com/jellyfin/jellyfin-media-player/blob/master/.gitmodules when I added fetchsubmodules the latest master branch builds on darwin; however it crashed during launching showing iconv related errors
https://github.com/mio-19/nurpkgs/commit/4b38a57a6e460bbcd2b63724652298734b919d11
```

❯ nix run .#jellyfin-media-player 
path '/Users/user/Documents/nurpkgs/pkgs/jellyfin-media-player' does not contain a 'flake.nix', searching up
warning: Git tree '/Users/user/Documents/nurpkgs' is dirty
dyld[86342]: Symbol not found: _libiconv
  Referenced from: <07957CEF-EEB5-36BA-82E1-F4E59E3214F5> /nix/store/0xi380xw339k8cz2bdl4c0pqghm3zda7-jellyfin-media-player-1.12.0-unstable-2025-11-25/Applications/Jellyfin Media Player.app/Contents/Frameworks/libidn2.0.dylib
  Expected in:     <0761956A-9436-33A8-A866-3B69FA204723> /nix/store/0xi380xw339k8cz2bdl4c0pqghm3zda7-jellyfin-media-player-1.12.0-unstable-2025-11-25/Applications/Jellyfin Media Player.app/Contents/Frameworks/libiconv.2.dylib
zsh: abort      nix run .#jellyfin-media-player
```

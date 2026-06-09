From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 09 Jun 2026 16:44:58 +0000
Message-ID: <513195.c4661945312@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4661945312
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last few reported problems (empty preview with AMD GPU) seem to be from `glew` update: #526521
- https://hydra.nixos.org/build/331072457 - current build on `nixos-unstable` with empty preview
- https://hydra.nixos.org/build/330700408 - previous build where preview works

Something related to EGL/GLX, similar to upstream issue:
https://github.com/nigels-com/glew/issues/431
Reverting `glew` update commit (https://github.com/NixOS/nixpkgs/commit/69c0f4482bbee86cb00fd315bea4b53948644e95) fixes preview for me.
If I remove this patch after revert, preview doesn't work again:
https://github.com/NixOS/nixpkgs/blob/4948a0f510402bf4cb01ac7e75582d4ae215de15/pkgs/by-name/gl/glew/package.nix#L38-L43

Updating `orca-slicer` to `2.4.0-beta` also fixes it, probably because they removed `glew` altogether:
https://github.com/OrcaSlicer/OrcaSlicer/commit/3e4af2c723780099e969c87709e00d76b8556308

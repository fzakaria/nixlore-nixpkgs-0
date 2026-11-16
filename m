From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij: the new `zellij terminal` feature is broken
Date: Mon, 16 Nov 2026 10:00:22 +0000
Message-ID: <588533.c6913257656@nixpkgs.nixlore.dev>
In-Reply-To: <588533@nixpkgs.nixlore.dev>
References: <588533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588533#issuecomment-6913257656
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my end with
```
LD_LIBRARY_PATH=$(nix eval --impure --raw --expr 'with import <nixpkgs> {}; lib.makeLibraryPath [pkgs.fontconfig pkgs.libglvnd pkgs.libxkbcommon pkgs.wayland]') zellij-terminal
```
and no other further package changes, seems like those are just missing in the wrapper.

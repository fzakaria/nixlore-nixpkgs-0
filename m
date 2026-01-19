From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ghcup: deprecate
Date: Mon, 19 Jan 2026 17:33:36 +0000
Message-ID: <481229.c3769493095@nixpkgs.nixlore.dev>
In-Reply-To: <481229@nixpkgs.nixlore.dev>
References: <481229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481229#issuecomment-3769493095
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LazyVim [Haskell extras](https://www.lazyvim.org/extras/lang/haskell) will attempt to install HLS via `ghcup`:
```
[INFO  Mon 19 Jan 2026 04:40:10 PM UTC] ...zy/mason.nvim/lua/mason-core/installer/InstallRunner.lua:40: Executing installer for Package(name=haskell-language-server) {
  debug = false,
  force = false,
  strict = false
}
[ERROR Mon 19 Jan 2026 04:40:13 PM UTC] ...zy/mason.nvim/lua/mason-core/installer/InstallRunner.lua:93: Installation failed for Package(name=haskell-language-server) error=spawn: bash failed with exit code 127 and signal 0. + ghcup --url-source=https://raw.githubusercontent.com/haskell/ghcup-metadata/master/ghcup-vanilla-0.0.9.yaml install hls 2.12.0.0 -i /home/<username>/.local/share/nvim/mason/packages/haskell-language-server
bash: line 2: ghcup: command not found
```
I understand a straightforward solution is just to have `haskell-language-server(-wrapper)?` installed in some kind of Nix way (config, shell, etc.). So, if you think fixing `ghcup` is irrelevant, since a workaround exists, I can rollback that commit and just jailbreak `xz`.

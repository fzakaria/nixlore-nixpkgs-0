From: "binyaaminofficial" <binyaaminofficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `repl` subcommand ignores git for flakes
Date: Tue, 28 Jul 2026 02:21:15 +0000
Message-ID: <545430.c5099200542@nixpkgs.nixlore.dev>
In-Reply-To: <545430@nixpkgs.nixlore.dev>
References: <545430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545430#issuecomment-5099200542
X-GitHub-Login: binyaaminofficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Here is a polite summary of the fix and workaround for issue #545430:
Issue Overview
When running nixos-rebuild repl on a local flake repository, nixos-rebuild-ng uses builtins.getFlake with a plain filesystem path. This causes Nix to copy the entire directory to /nix/store—including .git folders and .gitignore’d files—rather than treating it as a Git flake input.
How to Fix / Work Around
 * Workaround (Use git+file:// URL):
   If you want Nix to respect .gitignore and git untracked files while running nixos-rebuild repl, pass an explicit git+file flake URI:

   nixos-rebuild repl -F git+file://$(pwd)

 * Fix in Nixpkgs:
   This requires a fix in nixos-rebuild-ng (repl.nix.template) so that path arguments are automatically converted or resolved using Git flake mechanics rather than raw path coercion into builtins.getFlake.
Please feel free to ask if you would like help implementing the workaround in your setup!

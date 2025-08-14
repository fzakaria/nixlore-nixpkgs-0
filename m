From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 11:18:27 +0000
Message-ID: <433588.c3188086997@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3188086997
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike more user-interactive workflows and/or git hooks where copying nixpkgs to store would be noticeable and frustrating, an update script could probably get away it as it does other slow actions anyway. But the perfectionist in me would still like to explore other options before resorting to an unnecessary copy-to-store.

That said, `nix --extra-experimental-features 'flakes nix-command' fmt` could turn out to be the best simple solution to making the correct formatter available to update scripts.

I believe it is also compatible with https://github.com/NixOS/nixpkgs/issues/425551, so long as the CWD is _somewhere_ within the nixpkgs working tree? It wouldn't work if the user was trying to run update scripts from outside their nixpkgs repo, of course.

Include an additional shebang to load the nixpkgs shell is another option, but isn't really compatible with https://github.com/NixOS/nixpkgs/issues/425551 because it'd have to reference the CWD.

---

For me _I think_ the ideal solution looks like some combination of `-E 'with import ../../../.. {}; mkShell { packages = [ <list of packages> ]; }'` (proposed in https://github.com/NixOS/nixpkgs/issues/425551), together with exposing some CI-pinned stuff in the main `pkgs` tree, so that something like `ci.treefmt` could be included in such a shell.

That said, `-E 'with import ../../../.. {}; mkShell { packages = [ <list of packages> ]; }'` is much more verbose than `-p <list of packages>`, so I think we may struggle to get update-script authors & maintainers on board...

Or maybe we could expose the nixpkgs shell itself in the `pkgs` tree (`pkgs.dev-shell`)? This could then be overridden by update-scripts to add additional input packages.

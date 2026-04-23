From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Thu, 23 Apr 2026 15:27:41 +0000
Message-ID: <512390.rc3131915433@nixpkgs.nixlore.dev>
In-Reply-To: <512390@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3131915433
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1227,6 +1227,46 @@ let
> [...]
> +
> +              # TODO Wait for a new ghostel version in nixpkgs.
> +              src = pkgs.fetchFromGitHub {
> +                owner = "dakra";
> +                repo = "ghostel";
> +                rev = "465030e50a7971209d19b6b6123bbd87c6fafa09";
> +                hash = "sha256-2qGoDDeGZzBecXgv12kpfDNY3H0nGGekloXruSYUD1o=";
> +              };

> Update issue: zig deps are locked. emacs-ovelay update/migration needs a manual hash update.

I am not a big fan of keeping updating hashes in `melpa-package.nix`.  What about making a manual package for this elisp package with `passthru.updateScript`?

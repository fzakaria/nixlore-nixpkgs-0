From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:04:56 +0000
Message-ID: <568020.rc4128570267@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128570267
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    # since the M2-emacs repo doesn't keep tags, we use the submodule in in the
> +    # Macaulay2 repo, which has the correct revision pinned for the current version
> +    inherit (macaulay2.src) owner repo tag;
> +    rootDir = "M2/Macaulay2/editors/emacs";
> +    fetchSubmodules = true;
> +    hash = "sha256-8qnPzLR616Oypb6YGUm1cVj8jd1QDdeajHkVaTaEnX4=";
> +  };

Similar to version, `src` is likely to become out-of-sync, which results in a wrong `hash` after macaulay2 is bumped.

It seems this Emacs package is not tightly-coupled with `pkgs.macaulay2`.  If that's true, we should fetch from https://github.com/Macaulay2/M2-emacs instead.  Since `Macaulay2/M2-emacs` do not tag releases, we can ask the maintainers to create tags or we can just fetch the latest commit like this:

```
  version = "0-unstable-2026-09-28";

  src = fetchFromGitHub {
    owner = "Macaulay2";
    repo = "M2-emacs";
    rev = "cd539ae10fe4106df0372287d3bd93674aade480";
    hash = "sha256-1E5peZ8aEIeE/5ZB6DBC+sWROykhJlwaKMLA2F5msW0=";
  };

  passthru.updateScript = unstableGitUpdater { };
```

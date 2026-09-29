From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 21:32:49 +0000
Message-ID: <568020.rc4138547310@nixpkgs.nixlore.dev>
In-Reply-To: <568020.r5358639671@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.r5358639671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4138547310
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.26.06-unstable-2026-06-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "M2-emacs";
> +    rev = "ae882ab04da19f62c62462ef9604251a0b30a9f5";
> +    hash = "sha256-8qnPzLR616Oypb6YGUm1cVj8jd1QDdeajHkVaTaEnX4=";
> +  };

non-blocking:

If we do not add `passthru.updateScript`, then it makes more senses to me to use the same `rev` pointed by `pkgs.macaulay2` instead of the latest `rev`.

```nix
# manually specify version and rev, instead of getting it from pkgs.macaulay2,
# so that this package still builds in case pkgs.macaulay2 is updated but this package is not 
version = "1.26.6";
src = fetchFromGitHub {
  owner = "Macaulay2";
  repo = "M2-emacs";
  rev = "ae882ab04da19f62c62462ef9604251a0b30a9f5";
  hash = "";
};
```

Maybe also add a comment near pkgs.macaulay2.src like "do not forget to update Emacs package m2"?  (FYI, it is possible to create an updateScript for pkgs.macaulay2 that updates both pkgs.macaulay2 and the Emacs package m2.  If you want to go down the rabbit hole, we can do that in a future PR.)

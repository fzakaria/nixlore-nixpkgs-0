From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 12:26:06 +0000
Message-ID: <568020.rc4133416891@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128570267@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128570267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4133416891
X-GitHub-Login: coolcuber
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

I'm going to leave out the `unstableGitUpdater` because the package isn't modified very often and when it is, it should be kept in sync with the current packaged version of Macaulay2.

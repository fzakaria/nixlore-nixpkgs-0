From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 12:33:37 +0000
Message-ID: <568020.rc4133484595@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128576292@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128576292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4133484595
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # since the M2-emacs repo doesn't keep tags, we use the submodule in in the
> +    # Macaulay2 repo, which has the correct revision pinned for the current version
> +    inherit (macaulay2.src) owner repo tag;
> +    rootDir = "M2/Macaulay2/editors/emacs";
> +    fetchSubmodules = true;
> +    hash = "sha256-8qnPzLR616Oypb6YGUm1cVj8jd1QDdeajHkVaTaEnX4=";
> +  };
> +

Both of these files are accessible through Macaulay2 as `help "editing Macaulay2 code with Emacs"` and `help "running Macaulay2 in Emacs"`, respectively, so I don't think it's important to keep them in this package as well.

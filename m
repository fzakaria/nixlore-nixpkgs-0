From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:43:28 +0000
Message-ID: <568020.rc4128775981@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128570267@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128570267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128775981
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

I had the way you recommend originally but thought this might be better for keeping things synced. Even if that were the case, it looks like they're decoupling the Emacs package from the main build anyway in the next release or two anyway, so I'll switch it back.

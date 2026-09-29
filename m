From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:06:05 +0000
Message-ID: <568020.rc4128576292@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128576292
X-GitHub-Login: jian-lin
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

Should `M2-emacs.m2` and `M2-emacs-help.txt` be included in the build result?  There is no user interface to easily open them from Emacs though.
```suggestion
  files = ''(:defaults "M2-emacs.m2" "M2-emacs-help.txt")'';
```

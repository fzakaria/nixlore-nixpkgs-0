From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: fix build errors
Date: Wed, 03 Jun 2026 15:56:54 +0000
Message-ID: <526257.rc3350010861@nixpkgs.nixlore.dev>
In-Reply-To: <526257.rc3330366635@nixpkgs.nixlore.dev>
References: <526257@nixpkgs.nixlore.dev> <526257.rc3330366635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526257#discussion_r3350010861
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dateutils/package.nix b/pkgs/by-name/da/dateutils/package.nix
> @@ -12,20 +14,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-uP6gsJcUu63yArmzQ0zOa1nCgueGkmjQwIuFiA/btEY=";
>    };
>  
> -  # https://github.com/hroptatyr/dateutils/issues/148
> -  postPatch = "rm test/dzone.008.ctst";
> +  postPatch = ''
> +    substituteInPlace src/dexpr-scanner.l src/dexpr-parser.y \
> +      --replace-fail "extern int yyparse()" "extern int yyparse(dexpr_t *cur);"

Upstream was very swift in responding an providing an appropriate commit, which is now fetched as a patch in the dateutils nixpkg.

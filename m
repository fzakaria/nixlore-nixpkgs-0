From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add meta.identifier.cpeParts to a batch of packages
Date: Sat, 31 Jan 2026 11:52:08 +0000
Message-ID: <484003.rc2749455294@nixpkgs.nixlore.dev>
In-Reply-To: <484003.patch.196b38531751@nixpkgs.nixlore.dev>
References: <484003@nixpkgs.nixlore.dev> <484003.patch.196b38531751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484003#discussion_r2749455294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -600,5 +600,6 @@ stdenv.mkDerivation (finalAttrs: {
>        zivarah
>      ];
>      mainProgram = "git";
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "git" finalAttrs.version;

Doesn't seem correct, should be


```suggestion
    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "git-scm" finalAttrs.version;
```

See https://nvd.nist.gov/products/cpe/search/results?namingFormat=2.3&keyword=cpe%3A2.3%3Aa%3Agit-scm%3Agit

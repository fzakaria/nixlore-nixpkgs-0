From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.DBDCSV: fix build, 0.60 -> 0.62
Date: Sun, 14 Jun 2026 15:06:51 +0000
Message-ID: <531173.rc3409738660@nixpkgs.nixlore.dev>
In-Reply-To: <531173.patch.6636d2bf3dc2@nixpkgs.nixlore.dev>
References: <531173@nixpkgs.nixlore.dev> <531173.patch.6636d2bf3dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531173#discussion_r3409738660
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9731,6 +9731,9 @@ with self;
>        url = "mirror://cpan/authors/id/H/HM/HMBRAND/DBD-CSV-0.60.tgz";
>        hash = "sha256-AYuDow95mXm8jDwwRMixyAAc32C9w+dGhIgYGVJUtOc=";
>      };
> +    patches = [

You do not need to inline the patch here, please use `fetchpatch2` unless an adjustment to the patch is required:

This can be done with:

```nix
      (fetchpatch2 {
        name = "dbi.patch";
        url = "https://github.com/perl5-dbi/DBD-CSV/commit/ae091790398088a66b22fa572856bfeb4db4c78a.patch";
        hash = "sha256-d3k7H6gFXCsRGR3QPXCwqtL1+IXRv582P59FMtinTbE=";
        includes = [
          "t/70_csv.t"
          "t/lib.pl"
        ];
      })
```

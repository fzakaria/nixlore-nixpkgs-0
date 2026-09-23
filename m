From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: Fix compilation and module test
Date: Wed, 23 Sep 2026 19:49:07 +0000
Message-ID: <565943.rc4086633607@nixpkgs.nixlore.dev>
In-Reply-To: <565943.patch.acae6126e0c8@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev> <565943.patch.acae6126e0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943#discussion_r4086633607
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -62,6 +63,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
>          '_cmd: ClassVar[str] = "${lib.getExe gitSVN}"'
>    '';
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "typing_improvement"; # a prerequisite for the fix_migration patch
> +      url = "https://github.com/nijel/weblate/commit/df5aa0fd19287feb035eaf02323c72bcce92d1ad.patch";

```suggestion
      url = "https://github.com/WeblateOrg/weblate/commit/df5aa0fd19287feb035eaf02323c72bcce92d1ad.patch";
```

Makes it easier to check that the commit was actually merged into upstream's main.

From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: Fix compilation and module test
Date: Wed, 23 Sep 2026 19:50:32 +0000
Message-ID: <565943.rc4086646514@nixpkgs.nixlore.dev>
In-Reply-To: <565943.patch.acae6126e0c8@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev> <565943.patch.acae6126e0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943#discussion_r4086646514
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -62,6 +63,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      name = "typing_improvement"; # a prerequisite for the fix_migration patch
> +      url = "https://github.com/nijel/weblate/commit/df5aa0fd19287feb035eaf02323c72bcce92d1ad.patch";
> +      hash = "sha256-oOxCD5/g2XPwXtOKHHiiKV9caITxfoiWTzolwgwZobc=";
> +    })
> +    (fetchpatch {
> +      name = "fix_migration"; # should be included in post-2026.9.1 release
> +      url = "https://github.com/WeblateOrg/weblate/pull/21556.patch";

```suggestion
      url = "https://github.com/WeblateOrg/weblate/commit/7c4235779f89a421c7c6c24ee5bbbaa4f0ab50f1.patch";
```

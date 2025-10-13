From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Mon, 13 Oct 2025 21:54:21 +0000
Message-ID: <439689.rc2427392519@nixpkgs.nixlore.dev>
In-Reply-To: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2427392519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1690,9 +1674,9 @@ with import <nixpkgs> { };
> 
>  (
>    let
> -    packageOverrides = self: super: { scipy = super.scipy_0_17; };
> +    pythonPackages = python310Packages.overrideScope (_: super: { scipy = super.scipy_0_17; });
>    in
> -  (pkgs.python310.override { inherit packageOverrides; }).withPackages (ps: [ ps.blaze ])
> +  pythonPackages.python3.withPackages (ps: [ ps.blaze ])

```suggestion
  pythonPackages.python.withPackages (ps: [ ps.blaze ])
```

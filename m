From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Thu, 23 Oct 2025 14:58:13 +0000
Message-ID: <439689.rc2455462701@nixpkgs.nixlore.dev>
In-Reply-To: <439689.rc2427392519@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.rc2427392519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2455462701
X-GitHub-Login: RossSmyth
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

Good catch.

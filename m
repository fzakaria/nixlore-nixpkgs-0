From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.eigenpy: 3.13.0 -> 3.14.0 + clean, jrl-cmakemodules: fix, python3Packages.coal: add python3Packages.eigenpy.withCholmod support
Date: Sat, 05 Dec 2026 13:16:32 +0000
Message-ID: <597560.rc4811147455@nixpkgs.nixlore.dev>
In-Reply-To: <597560.patch.c02aa1b87e31@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev> <597560.patch.c02aa1b87e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560#discussion_r4811147455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coal/default.nix b/pkgs/development/python-modules/coal/default.nix
> @@ -35,6 +36,12 @@ toPythonModule (
>      ++ super.propagatedBuildInputs
>      ++ lib.optional buildStandalone coal;
>  
> +    buildInputs =
> +      super.buildInputs
> +      ++ lib.optional eigenpy.withCholmod [
> +        suitesparse
> +      ];

```suggestion
      ++ lib.optional eigenpy.withCholmod suitesparse;
```

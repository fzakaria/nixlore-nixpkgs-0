From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Thu, 08 Oct 2026 05:31:52 +0000
Message-ID: <571272.rc4215181587@nixpkgs.nixlore.dev>
In-Reply-To: <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4215181587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -79,8 +81,11 @@ python.pkgs.buildPythonApplication rec {
> [...]
>  
> -  passthru.tests = {
> -    inherit (nixosTests) immich;
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) immich;
> +    };
> +    immich-models = callPackage ./immich-models.nix { };

```suggestion
    immich-models = python3.pkgs.callPackage ./immich-models.nix { };
```

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ci/eval,release}: migrate supported systems to `top-level`
Date: Wed, 25 Feb 2026 17:20:21 +0000
Message-ID: <492103.rc2854338111@nixpkgs.nixlore.dev>
In-Reply-To: <492103.patch.24d5ac84b356@nixpkgs.nixlore.dev>
References: <492103@nixpkgs.nixlore.dev> <492103.patch.24d5ac84b356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492103#discussion_r2854338111
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -53,7 +52,9 @@ let
>        );
>      };
>  
> -  supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
> +  supportedSystems = builtins.fromJSON (
> +    builtins.readFile ../../pkgs/top-level/release-susupported-systems.json

Something off here:

```suggestion
    builtins.readFile ../../pkgs/top-level/release-supported-systems.json
```

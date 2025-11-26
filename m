From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylance-cli: 0.7.1 -> 0.7.4, add version test
Date: Wed, 26 Nov 2025 09:57:16 +0000
Message-ID: <464612.rc2564326212@nixpkgs.nixlore.dev>
In-Reply-To: <464612.patch.3bc875379a3b@nixpkgs.nixlore.dev>
References: <464612@nixpkgs.nixlore.dev> <464612.patch.3bc875379a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464612#discussion_r2564326212
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
> @@ -2,17 +2,26 @@
> [...]
> -    hash = "sha256-Cdv+Lz+l0+8Jdk9stHACXDbUPedM/YryDMExdsqVvsU=";
> +    hash = "sha256-lGgKmNqZ0nflVAM3GMDwGgxnXyLCqVz1bTUsvabXmj8=";
>    };
>  
> -  cargoHash = "sha256-cwgR5AHCeS9YkaJlyFxvEOrBXg7/tXNGXgtSEPHAwm4=";
> +  cargoHash = "sha256-HWZQNEKTyNnmA1twN5cfo5RY2tOeCnL6zEp+M4F+Tqg=";
> +
> +  passthru.tests.version = testers.testVersion {

We usually prefer `versionCheckHook` now as it eliminates one more derivation, and always fails loudly. `testers.testVersion` can still be used if the intention is to get rid of the influence of build environment, which usually isn't the case for rust.

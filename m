From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Mon, 02 Feb 2026 18:40:04 +0000
Message-ID: <484614.rc2755737864@nixpkgs.nixlore.dev>
In-Reply-To: <484614.rc2755524060@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev> <484614.rc2755524060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#discussion_r2755737864
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -50,30 +50,18 @@ let
> [...]
> +            __intentionallyOverridingVersion = true;
> +          })).overrideAttrs
> +            (oldAttrs: {
> +              src = fetchzip {
> +                inherit (oldAttrs.src) url;
> +                hash =
> +                  dartHash.${stdenv.hostPlatform.system}
> +                    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

No, I'm packaging Dart from source code, and I expect them to provide the same interface. Can use fetchurl in newer versions of Flutter to replace this in the future.

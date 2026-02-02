From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Mon, 02 Feb 2026 17:42:02 +0000
Message-ID: <484614.rc2755524060@nixpkgs.nixlore.dev>
In-Reply-To: <484614.patch.5645616b5de2@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev> <484614.patch.5645616b5de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#discussion_r2755524060
X-GitHub-Login: SuperSandro2000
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

This looks a bit hacky to me. Could we use plain override instead and make this interface intentional?

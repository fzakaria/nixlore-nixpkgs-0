From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: switch to zig fetcher
Date: Mon, 16 Nov 2026 18:57:41 +0000
Message-ID: <589123.rc4590104680@nixpkgs.nixlore.dev>
In-Reply-To: <589123.patch.4077b9f5ec85@nixpkgs.nixlore.dev>
References: <589123@nixpkgs.nixlore.dev> <589123.patch.4077b9f5ec85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589123#discussion_r4590104680
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
> @@ -49,7 +47,10 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
>        hash = "sha256-A5Mn+mfIefOsX+eNBRHrDVkqFDVrD3iXDNsUL4TPhKo=";
>      };
>  
> -    deps = callPackage ./deps_0_14.nix { };
> +    zigDeps = zig_0_14.fetchDeps {
> +      inherit (finalAttrs) src pname version;
> +      hash = "sha256-5ub+AA2PYuHrzPfouii/zfuFmQfn6mlMw4yOUDCw3zI=";
> +    };

i feel like the fetcher should error on eval if `fetchAll` is enabled on 0.14.x, but this version will soon be removed, so it'll be redundant

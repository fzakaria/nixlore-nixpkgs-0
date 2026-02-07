From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Sat, 07 Feb 2026 09:23:22 +0000
Message-ID: <487443.rc2777314892@nixpkgs.nixlore.dev>
In-Reply-To: <487443.patch.91e9810dc301@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev> <487443.patch.91e9810dc301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443#discussion_r2777314892
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -1,199 +1,11 @@
> [...]
> -          dontBuild = true;
> -          outputHashMode = "recursive";
> -        }
> -        // hash'
> -      )
> -    )
> -  );
> +  fetchPnpmDeps = callPackage ./pnpm-fetch-deps.nix { };

As we are using `callPackages` in all-packages.nix, this will cause the derivation to be wrapped twice.

IIRC, this does break `.override`. I think otherwise the changes for umami wouldn't even be needed in that case

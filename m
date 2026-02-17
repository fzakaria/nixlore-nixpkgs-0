From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Tue, 17 Feb 2026 00:12:12 +0000
Message-ID: <487443.rc2814443678@nixpkgs.nixlore.dev>
In-Reply-To: <487443.rc2777314892@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev> <487443.rc2777314892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443#discussion_r2814443678
X-GitHub-Login: RossSmyth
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

> For the case of fetchPnpmDeps, I honestly think that .override should be the primary interface, as all args are passed to the final derivation anyway.

That is unlike the direction of NIxpkgs in general, and unlike most derivation builders.

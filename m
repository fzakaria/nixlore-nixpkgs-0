From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Sun, 15 Feb 2026 21:14:39 +0000
Message-ID: <487443.rc2809969821@nixpkgs.nixlore.dev>
In-Reply-To: <487443.rc2777314892@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev> <487443.rc2777314892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443#discussion_r2809969821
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

I don't quite see how your point relates to overriding inputs using `.override`, as we are not even changing the derivation, but just its inputs.

In general, overriding derivations (both inputs and attrs) comes with a lot of assumptions, and as there is usually no defined contract, they are indeed prone to breakage. Though I would argue that `.override` is typically less prone to breakage, in part due to the fairly static nature of input args.

For the case of `fetchPnpmDeps`, I honestly think that `.override` should be the primary interface, as all args are passed to the final derivation anyway.

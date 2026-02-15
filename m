From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Sun, 15 Feb 2026 20:49:42 +0000
Message-ID: <487443.rc2809947359@nixpkgs.nixlore.dev>
In-Reply-To: <487443.rc2777314892@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev> <487443.rc2777314892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443#discussion_r2809947359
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

it is prone to breakage because derivation are only made to build a single version of each package. The fact that it builds others is mainly coincidence. It is not forwards-compatible because say the package being overridden has a change in how it is built in a new version, for example changing from autotools to meson. Now the override is broken

https://github.com/NixOS/nixpkgs/blob/629c1974f38a329330ada72abacb85b239b495df/pkgs/README.md#overrideattrs-and-overridepythonattrs

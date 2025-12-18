From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 01:15:29 +0000
Message-ID: <469437.rc2629148318@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2629148318
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -2,13 +2,21 @@
> [...]
> +  authelia-web ? callPackage ./web.nix {
> +    inherit
> +      nodejs
> +      fetchPnpmDeps
> +      pnpmConfigHook
> +      fetchFromGitHub
> +      ;
> +  },

This removed `pnpm`, but seems like the package still builds.
I'm not sure why are only some of the arguments listed here while others are inferred like `stdenv`, I imagine it's because of overriding, which is probably only needed for `nodejs` and `pnpm`.

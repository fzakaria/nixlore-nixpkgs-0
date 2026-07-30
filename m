From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdl: modernize
Date: Thu, 30 Jul 2026 17:36:07 +0000
Message-ID: <546054.rc3684924417@nixpkgs.nixlore.dev>
In-Reply-To: <546054.rc3684882363@nixpkgs.nixlore.dev>
References: <546054@nixpkgs.nixlore.dev> <546054.rc3684882363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546054#discussion_r3684924417
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
> @@ -10,13 +10,17 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "qdl";
>    version = "2.7.1";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;

strictDeps enforces separation of build time vs run time dependencies (nativeBuildInputs vs buildInputs)

Structured attrs changes the way that environment variables are passed to stdenv from nix. 

Both are required in all new packages and are enforced by CI. This just modernizes your package to meet these standards.

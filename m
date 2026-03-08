From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Sun, 08 Mar 2026 17:59:34 +0000
Message-ID: <497465.rc2902199839@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc2901580780@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc2901580780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r2902199839
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +  nix-update-script,
> +  node-gyp,
> +  nodejs,
> +  python3,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

I switched the fixed-output `node_modules` derivation to `stdenvNoCC`, but kept the final derivation on `stdenv` because it rebuilds `node-pty` with `node-gyp` in `configurePhase`, so it still needs the compiler toolchain.

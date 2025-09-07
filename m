From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perfect_dark: un-vendor gzip; refactor derivation builder; add updateScript
Date: Sun, 07 Sep 2025 02:12:28 +0000
Message-ID: <440718.rc2328443052@nixpkgs.nixlore.dev>
In-Reply-To: <440718.rc2328143819@nixpkgs.nixlore.dev>
References: <440718@nixpkgs.nixlore.dev> <440718.rc2328143819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440718#discussion_r2328443052
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -72,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    preConfigure = ''
> -    patchShebangs --build .
> +    patchShebangs --build tools/assetmgr

I agree with @normalcea here. It's best if we have absolute control over which files in the source are executable.

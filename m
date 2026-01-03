From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: fix cygwin build
Date: Sat, 03 Jan 2026 16:45:22 +0000
Message-ID: <476285.rc2659020048@nixpkgs.nixlore.dev>
In-Reply-To: <476285.patch.3d54445b2b04@nixpkgs.nixlore.dev>
References: <476285@nixpkgs.nixlore.dev> <476285.patch.3d54445b2b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476285#discussion_r2659020048
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -52,6 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
>      sed -i '1{;/#!\/bin\/sh/aPATH="'$out'/bin:$PATH"
>      }' $out/bin/*
>    ''
> +  # avoid wrapping the actual executable on cygwin because changing the
> +  # extension will break dll linking

Can we create an issue for this problem? It seems like `wrapProgram` should itself be changed for Cygwin.

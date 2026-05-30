From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aionui-web: init at 2.1.5
Date: Sat, 30 May 2026 16:33:45 +0000
Message-ID: <525116.rc3329011646@nixpkgs.nixlore.dev>
In-Reply-To: <525116.patch.377c07ec380b@nixpkgs.nixlore.dev>
References: <525116@nixpkgs.nixlore.dev> <525116.patch.377c07ec380b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525116#discussion_r3329011646
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aionui-web/package.nix b/pkgs/by-name/ai/aionui-web/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  xz,
> +  zlib,
> +  gcc-unwrapped,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Perhaps `stdenvNoCC` would be preferable, as you do not really need a compiler for the package? I also suggest adding `dontConfigure = true` and `dontBuild = true` in this case.

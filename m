From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: build with OpenShadingLanguage support; openimageio: build with python; openshadinglanguage: improve; openusd: improve
Date: Tue, 06 Jan 2026 06:30:41 +0000
Message-ID: <459786.rc2663799342@nixpkgs.nixlore.dev>
In-Reply-To: <459786.patch.6f1f0a3d5bba@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev> <459786.patch.6f1f0a3d5bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786#discussion_r2663799342
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -165,7 +164,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "WITH_CYCLES_DEVICE_ONEAPI" false)
>      (lib.cmakeBool "WITH_CYCLES_DEVICE_OPTIX" cudaSupport)
>      (lib.cmakeBool "WITH_CYCLES_EMBREE" embreeSupport)
> -    (lib.cmakeBool "WITH_CYCLES_OSL" false)
> +    (lib.cmakeBool "WITH_CYCLES_OSL" true)

Please add a comment explaining why Cycles GPU + OSL doesn’t work, and include a link to this PR.

~~Also, I suspect that only Cycles GPU + OSL is broken. Cycles GPU without OSL should still work, right?~~ 

Update: Cycles GPU without OSL still work

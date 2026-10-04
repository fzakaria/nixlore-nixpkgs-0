From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: modernize
Date: Sun, 04 Oct 2026 17:24:15 +0000
Message-ID: <570086.rc4178601928@nixpkgs.nixlore.dev>
In-Reply-To: <570086.patch.d47880b13fe0@nixpkgs.nixlore.dev>
References: <570086@nixpkgs.nixlore.dev> <570086.patch.d47880b13fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570086#discussion_r4178601928
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
> @@ -104,29 +108,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
> -  ++ lib.optional enableCuda (lib.cmakeBool "OCTOPUS_CUDA" true)
> +  ++ lib.optionals enableCuda [ (lib.cmakeBool "OCTOPUS_CUDA" true) ]
>    ++ lib.optionals enableHip [
>      (lib.cmakeBool "OCTOPUS_HIP" true)
> -    "-DHIP_ROOT_DIR=${rocmPackages.clr}"
> -    "-DCMAKE_MODULE_PATH=${rocmPackages.clr}/lib/cmake/hip"
> +    (lib.cmakeFeature "HIP_ROOT_DIR" rocmPackages.clr.outPath)

Why is `outPath` needed here? Is that a result of `strictDeps`?

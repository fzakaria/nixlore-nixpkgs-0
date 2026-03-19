From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {avogadro2,avogadrolibs,molequeue}: migrate to by-name
Date: Thu, 19 Mar 2026 08:59:04 +0000
Message-ID: <467984.rc2958683228@nixpkgs.nixlore.dev>
In-Reply-To: <467984.patch.defff9f32746@nixpkgs.nixlore.dev>
References: <467984@nixpkgs.nixlore.dev> <467984.patch.defff9f32746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467984#discussion_r2958683228
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avogadrolibs/package.nix b/pkgs/by-name/av/avogadrolibs/package.nix
> @@ -84,12 +85,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postInstall = ''
>      substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsConfig.cmake \
> -      --replace "$out/" ""
> +      --replace-fail "$out/" ""
>  
>      substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsTargets.cmake \
> -      --replace "_IMPORT_PREFIX}/$out" "_IMPORT_PREFIX}/"
> +      --replace-fail '_IMPORT_PREFIX $out' '_IMPORT_PREFIX /'

I try to build it, but it doesn't seem to work as expected here. So please do not merge immediately.

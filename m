From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmarm: init at 1.44
Date: Mon, 24 Aug 2026 03:28:41 +0000
Message-ID: <553383.c5390369123@nixpkgs.nixlore.dev>
In-Reply-To: <553383@nixpkgs.nixlore.dev>
References: <553383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553383#issuecomment-5390369123
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I took a look at the packaging and tried to improve it. Here's what I ended up changing:
> 
> Firstly, I used `fetchurl` to fetch the zip itself unextracted, instead of trying to unpack it in the fetcher. Then, I used `unzip` myself inside the build.
> 
> Next, I put the overlaying logic inside `prePatch` instead of `postUnpack` so that `$sourceRoot` doesn't need to appear anywhere.
> 
> Lastly, I took inspiration from the `fasm` package and instead of `cd`-ing into the directory with the .asm file, I just didn't, and just specified the path to the .asm file
> 
> There are other small changes, like removing an unnecessary `mkdir` and adjusting the whitespace and ordering.
> 
> ```diff
> diff --git a/pkgs/by-name/fa/fasmarm/package.nix b/pkgs/by-name/fa/fasmarm/package.nix
> index cd0c3e7acb1d..fbf29748ca87 100644
> --- a/pkgs/by-name/fa/fasmarm/package.nix
> +++ b/pkgs/by-name/fa/fasmarm/package.nix
> @@ -1,18 +1,13 @@
>  {
> -  stdenv,
>    lib,
> -  fetchzip,
> +  stdenv,
> +  fetchurl,
> +
>    fasm,
>    makeBinaryWrapper,
> +  unzip,
>  }:
> -let
> -  fasmarmSrc = fetchzip {
> -    url = "https://arm.flatassembler.net/FASMARM_small.ZIP";
> -    hash = "sha256-gy5Ypx+awJ1+TbMVEyN91Kam6H2tZ4NGVEAHmyz2V8E=";
> -    stripRoot = false;
> -    extension = "zip";
> -  };
> -in
> +
>  stdenv.mkDerivation {
>    pname = "fasmarm";
>    version = "1.44";
> @@ -21,8 +16,15 @@ stdenv.mkDerivation {
>    # a separate FASM-based executable.
>    src = fasm.src;
>  
> -  postUnpack = ''
> -    cp -r ${fasmarmSrc}/. "$sourceRoot"
> +  # Unfortunately the download URL is unversioned. New releases are rare so this should be fine most of the time
> +  # When there's a new release the hash needs to be regenerated
> +  fasmarmOverlay = fetchurl {
> +    url = "https://arm.flatassembler.net/FASMARM_small.ZIP";
> +    hash = "sha256-5ZzGl/C+hHRVYVyYBRns7hl3gy+cy89Eiq+9/nokk4Q=";
> +  };
> +
> +  prePatch = ''
> +    unzip "$fasmarmOverlay"
>    '';
>  
>    strictDeps = true;
> @@ -35,29 +37,22 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [
>      fasm
>      makeBinaryWrapper
> +    unzip
>    ];
>  
> -  buildPhase =
> -    let
> -      sourceDir = "source/linux${lib.optionalString stdenv.hostPlatform.isx86_64 "/x64"}";
> -    in
> -    ''
> -      runHook preBuild
> +  buildPhase = ''
> +    runHook preBuild
>  
> -      buildRoot=$PWD
> -      cd ${sourceDir}
> -      fasm -m 65536 fasmarm.asm "$buildRoot/fasmarm"
> -      cd "$buildRoot"
> +    fasm -m 65536 source/linux${lib.optionalString stdenv.hostPlatform.isx86_64 "/x64"}/fasmarm.asm fasmarm
>  
> -      runHook postBuild
> -    '';
> +    runHook postBuild
> +  '';
>  
>    installPhase = ''
>      runHook preInstall
>  
>      install -Dm755 fasmarm $out/bin/fasmarm
>  
> -    mkdir -p $doc/share/doc/fasmarm
>      # Both licenses require reproducing their notices with binary distributions.
>      install -Dm644 license.txt $doc/share/doc/fasmarm/LICENSE.fasm
>      sed -n '1,34p' source/armv8.inc > $doc/share/doc/fasmarm/LICENSE.fasmarm
> @@ -89,6 +84,7 @@ stdenv.mkDerivation {
>  
>      runHook postInstallCheck
>    '';
> +
>    meta = {
>      description = "FASM-based assembler for 32-bit and 64-bit ARM processors";
>      homepage = "https://arm.flatassembler.net/";
> ```

Thanks! After this patch I'm pretty sure the entire PR is other people's code :), but I'm learning alot so that's good.

From: "qrzbing" <qrzbing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.2.1 -> 3.0.2
Date: Fri, 29 May 2026 02:26:46 +0000
Message-ID: <525249.rc3321786435@nixpkgs.nixlore.dev>
In-Reply-To: <525249.rc3321248201@nixpkgs.nixlore.dev>
References: <525249@nixpkgs.nixlore.dev> <525249.rc3321248201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525249#discussion_r3321786435
X-GitHub-Login: qrzbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apktool/package.nix b/pkgs/by-name/ap/apktool/package.nix
> @@ -39,18 +38,22 @@ stdenv.mkDerivation (finalAttrs: {
>      install -D ${finalAttrs.src} "$out/libexec/apktool/apktool.jar"
>      mkdir -p "$out/bin"
>      makeWrapper "${jre}/bin/java" "$out/bin/apktool" \
> -        --add-flags "-jar $out/libexec/apktool/apktool.jar" \
> -        --prefix PATH : ${lib.getBin aapt}
> +      --add-flags "-Xmx1024M" \
> +      --add-flags "-Dfile.encoding=utf-8" \
> +      --add-flags "-Djdk.util.zip.disableZip64ExtraFieldValidation=true" \

Apktool wrap those flags in scripts by default:

https://github.com/iBotPeaches/Apktool/blob/b4a8719101b250b6ad26a7829482c06767a7bbc4/scripts/linux/apktool#L57-L61

Is this unnecessary to allow users to customize?

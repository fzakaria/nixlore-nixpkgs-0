From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apktool: 2.2.1 -> 3.0.2
Date: Thu, 28 May 2026 23:38:53 +0000
Message-ID: <525249.rc3321248201@nixpkgs.nixlore.dev>
In-Reply-To: <525249.patch.e4c958a6390a@nixpkgs.nixlore.dev>
References: <525249@nixpkgs.nixlore.dev> <525249.patch.e4c958a6390a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525249#discussion_r3321248201
X-GitHub-Login: mio-aotearoa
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

why is this flag needed?

From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 3.1.12 -> 3.6.6
Date: Fri, 10 Apr 2026 01:24:25 +0000
Message-ID: <508116.rc3061536028@nixpkgs.nixlore.dev>
In-Reply-To: <508116.rc3058813774@nixpkgs.nixlore.dev>
References: <508116@nixpkgs.nixlore.dev> <508116.rc3058813774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508116#discussion_r3061536028
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
> @@ -54,10 +54,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace application/src/main/java/nl/jixxed/eliteodysseymaterials/FXApplication.java \
>        --replace-fail 'versionPopup();' ""
>  
> -    for f in build.gradle */build.gradle; do
> -      substituteInPlace $f \
> -        --replace-fail 'vendor = JvmVendorSpec.AZUL' ""
> -    done
> +    substituteAllInPlace build.gradle bootstrap/build.gradle application/build.gradle --replace-fail 'vendor = JvmVendorSpec.AZUL' ""

Ok good to know. But even then i still cant revert this, cause the loop broke something. It wanted to replace stuff in a copy of the build.gradle without that AZULE stuff in it and failed. So thats why i replaced the entire look

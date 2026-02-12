From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] balatro: add support for Google Play and Xbox PC editions
Date: Thu, 12 Feb 2026 10:16:31 +0000
Message-ID: <487860.rc2797979965@nixpkgs.nixlore.dev>
In-Reply-To: <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev> <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860#discussion_r2797979965
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -78,25 +128,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cat ${lib.getExe love} $loveFile > $out/share/Balatro
>      chmod +x $out/share/Balatro
>  
> -    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods "--prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so' --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ curl ]}'"}
> +    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods ''
> +      --prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so' \
> +      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ curl ]}'
> +    ''}

Nit: belongs in the previous commit touching this line.

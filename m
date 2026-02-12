From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] balatro: add support for Google Play and Xbox PC editions
Date: Thu, 12 Feb 2026 10:10:25 +0000
Message-ID: <487860.rc2797952574@nixpkgs.nixlore.dev>
In-Reply-To: <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev> <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860#discussion_r2797952574
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -57,16 +64,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
>      install -Dm644 $srcIcon $out/share/icons/hicolor/scalable/apps/balatro.png
>  
>      cat ${lib.getExe love} $patchedExe > $out/share/Balatro
>      chmod +x $out/share/Balatro
>  
> -    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods "--prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so'"}
> +    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods "--prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so' --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ curl ]}'"}

Nit: this is starting to be a very long line.

From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 16:20:07 +0000
Message-ID: <504524.rc3023156492@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3023062779@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3023062779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3023156492
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  installPhase =
> +    let
> +      sharedLib = if stdenv.hostPlatform.isDarwin then "libbase91.dylib" else "libbase91.so";
> +    in
> +    ''
> +      mkdir -p $out/lib $out/include
> +      cp ${sharedLib} libbase91.a $out/lib/
> +      cp base91.h $out/include/

Fixed: added `runHook preInstall`/`runHook postInstall` around the install commands.

From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:58:22 +0000
Message-ID: <504524.rc3023035247@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3022984904@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3022984904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3023035247
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildPhase =
> +    let
> +      sharedLib = if stdenv.hostPlatform.isDarwin then "libbase91.dylib" else "libbase91.so";
> +      sharedFlags = if stdenv.hostPlatform.isDarwin then "-dynamiclib" else "-shared";
> +    in
> +    ''
> +      $CC -O2 -fPIC ${sharedFlags} -o ${sharedLib} base91.c
> +      $CC -O2 -c base91.c -o base91.o

Fixed: added `-Wl,-install_name,$out/lib/libbase91.dylib` on Darwin and `-Wl,-soname,libbase91.so` on Linux.

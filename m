From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:49:20 +0000
Message-ID: <504524.rc3022984904@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022984904
X-GitHub-Login: copilot-pull-request-reviewer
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

On Darwin, the produced `libbase91.dylib` is linked without setting an `install_name` (LC_ID_DYLIB). This commonly leads to consumers recording a non-store install name (often just `libbase91.dylib`), which can break runtime loading/linking in Nix environments. Please pass an explicit install name when building the dylib (e.g., via `-Wl,-install_name,$out/lib/${sharedLib}` or an `@rpath`-based install name consistent with the repo’s conventions).

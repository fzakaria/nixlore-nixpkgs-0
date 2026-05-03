From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 03 May 2026 14:54:53 +0000
Message-ID: <507754.rc3178285306@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3178285306
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mv src-tauri/target/${stdenv.hostPlatform.rust.rustcTarget}/release/bundle/deb/*/data/usr/* $out/
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications $out/bin
> +    mv src-tauri/target/${stdenv.hostPlatform.rust.rustcTarget}/release/bundle/macos/Handy.app \
> +      $out/Applications/
> +    makeWrapper "$out/Applications/Handy.app/Contents/MacOS/handy" "$out/bin/handy"

Maybe a simple symlink would be better here.

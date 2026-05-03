From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 03 May 2026 14:50:28 +0000
Message-ID: <507754.rc3178279968@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3178279968
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +
> +    # Strip cbindgen build steps
> +    find "$cargoDepsCopy" -path "*/ferrous-opencc-*/build.rs" \
> +      -exec sed -i -e '/cbindgen::Builder::new/{:l;/write_to_file/!{N;bl};d}' {} +
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    find "$cargoDepsCopy" -path "*/libappindicator-sys-*/src/lib.rs" \
> +    -exec sed -i 's|libayatana-appindicator3.so.1|${libayatana-appindicator}/lib/libayatana-appindicator3.so.1|' {} +

Do you think this could be replaced by `substituteInPlace`? The advantage of it over `sed` is that you'd get a failing build if all of a sudden the `sed` commands will do nothing.

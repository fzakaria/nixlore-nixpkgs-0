From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 03 May 2026 16:28:43 +0000
Message-ID: <507754.rc3178409712@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3178282378@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3178282378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3178409712
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +      .bundle.macOS += { signingIdentity: null, hardenedRuntime: false }
> +    '
> +
> +    patch_json "package.json" 'del(.scripts.postinstall)'
> +
> +    # Strip cbindgen build steps
> +    find "$cargoDepsCopy" -path "*/ferrous-opencc-*/build.rs" \
> +      -exec sed -i -e '/cbindgen::Builder::new/{:l;/write_to_file/!{N;bl};d}' {} +

Yeah, `substituteInPlace` only does literals as far as I know.

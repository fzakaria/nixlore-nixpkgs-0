From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix 1.98.0 build on darwin
Date: Thu, 03 Sep 2026 01:08:00 +0000
Message-ID: <556949.rc3920109225@nixpkgs.nixlore.dev>
In-Reply-To: <556949.patch.5b4742e82305@nixpkgs.nixlore.dev>
References: <556949@nixpkgs.nixlore.dev> <556949.patch.5b4742e82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556949#discussion_r3920109225
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -65,6 +65,21 @@ rec {
> [...]
> +      # toolchain, leading to missing symbols.
> +      # Rename the dylib that upstream ships to avoid the shadowing, similar
> +      # to what upstream already does for linux.
> +      if [ -e "$out/lib/libLLVM.dylib" ]; then
> +        versioned=libLLVM-rust-bootstrap-${version}.dylib
> +        mv "$out/lib/libLLVM.dylib" "$out/lib/$versioned"
> +        install_name_tool -id "@rpath/$versioned" "$out/lib/$versioned"
> +        find "$out/bin" "$out/lib" -type f \( -perm -0100 -o -name '*.dylib' \) \

This will act on e.g. shell scripts... which is not ideal, but it should still work. We **could** do smth like what firefox does to detect Mach-O's: `otool -l "$file" 2>/dev/null | grep -F 'LC_ID_DYLIB'`

Anyway, since this unbreaks `rustc` on darwin, it's more important to get this merged than bike-shedding over the best shape of the check. :)

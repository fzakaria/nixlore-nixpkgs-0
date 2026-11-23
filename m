From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Mon, 23 Nov 2026 14:44:23 +0000
Message-ID: <496059.rc4667351648@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4644381539@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4644381539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4667351648
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  sourceRoot = "${finalAttrs.src.name}/rust/uefi";
> +  cargoHash = "sha256-7s1K80YIuqeEw0jhkXOCOdBKEMN/2v/FWPk3X7SaBDE=";
> +
> +  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
> +  # -flavor link which will break the whole command-line processing for the ld.lld linker.
> +  RUSTFLAGS = "-C linker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld.lld -C linker-flavor=lld-link";
> +  # Does not support MSVC style options yet (?).
> +  auditable = false;

You should expose the LLD driver under aliases in bintools-wrapper.
that is:

- expand the `for` list in the symlink creation loop in bintools-wrapper/default.nix to add lld, lld-link, wasm-ld
- `lld` is a multi target linker, so produce it also under all its architecture specific binaries, e.g. `ln -s lld $arch-lld` or something like that.

Once you do that, nixpkgs' rustc will call the unprefixed linker called `lld` which is actually `x86_64-unknown-uefi-lld` and this will work out of the box.

Rust should understand automatically which linker flavor to use based on the name of the linker.

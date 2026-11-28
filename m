From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sat, 28 Nov 2026 04:49:50 +0000
Message-ID: <496059.rc4725560033@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4644381539@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4644381539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4725560033
X-GitHub-Login: ThinkChaos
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

Thanks!

I updated bintools-wrapper as you said but diverged after that: I believe `setEnv` must be updated as it was forcing `cc` as the linker, which is why we were forced to re-override it in the package before.  
I instead set the linker to `$arch-lld-link` when targeting UEFI, which works without updating the `lld` package itself since the for loop in bintools-wrapper already creates the `$arch-lld-link` executable.

All-in-all the stub now builds without any `RUSTFLAGS`.

I think the same approach would work for WASM which AFAIU requires a similar explicit linker in packages ATM.

I'll rebase tomorrow and I think we can merge after that!

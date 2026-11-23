From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Mon, 23 Nov 2026 03:05:52 +0000
Message-ID: <496059.rc4661435595@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4644381539@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4644381539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4661435595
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

I marked cargo-audit as broken when targeting UEFI which removes the need for `audit = false` in UEFI apps.

I could not figure out how to nicely set the linker & link-flavor centrally though. I tried both [cargoSetupHook](https://github.com/NixOS/nixpkgs/blob/29484b5a5502bc40b65b210790f89c5cf355d8a6/pkgs/build-support/rust/hooks/default.nix#L88) and [setEnv](https://github.com/NixOS/nixpkgs/blob/29484b5a5502bc40b65b210790f89c5cf355d8a6/pkgs/build-support/rust/lib/default.nix#L80) but didn't manage to get both `linker` and `linker-flavor` to propagate nicely.  
Any tips @RaitoBezarius?

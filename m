From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: warn on explicit useFetchCargoVendor
Date: Sat, 26 Jul 2025 10:44:03 +0000
Message-ID: <428565.rc2232840673@nixpkgs.nixlore.dev>
In-Reply-To: <428565.rc2232840252@nixpkgs.nixlore.dev>
References: <428565@nixpkgs.nixlore.dev> <428565.rc2232840252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428565#discussion_r2232840673
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -72,7 +72,11 @@ lib.extendMkDerivation {
>      }@args:
>  
>      assert lib.assertMsg useFetchCargoVendor
> -      "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05";
> +      "buildRustPackage: `useFetchCargoVendor` is non‐optional and enabled by default as of 25.05, remove it";
> +
> +    assert lib.warnIf (args ? useFetchCargoVendor)

- Removing the first assertion would downgrade it from an error to a warning
- The warning is only contained in an `assert ... true` to avoid unnecessary indentation changes, as suggested by @emilazy

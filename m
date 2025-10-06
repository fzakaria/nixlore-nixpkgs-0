From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Mon, 06 Oct 2025 23:58:13 +0000
Message-ID: <435278.rc2408994292@nixpkgs.nixlore.dev>
In-Reply-To: <435278.patch.cdb722fa01b2@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev> <435278.patch.cdb722fa01b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#discussion_r2408994292
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -23,6 +26,9 @@ lib.extendMkDerivation {
>      "cargoUpdateHook"
>      "cargoLock"
>      "useFetchCargoVendor"
> +    "PKG_CONFIG_ALLOW_CROSS"
> +    "RUST_LOG"

Before this PR, passing `PKG_CONFIG_ALLOW_CROSS` and `RUST_LOG` directly to `rustPlatform.buildRustPackage` will be ignored silently. However, as these environment variable attributes are now specified via `env`, direct specification will result in evaluation error.

I added these two exclude names to keep the previous behaviour and prevent breaking out-of-tree packages that accidently specify these two arguments. Now I think it would be a better design decision to give ill-configured packages an evaluation error.

```suggestion
```

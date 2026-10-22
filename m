From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Thu, 22 Oct 2026 09:51:47 +0000
Message-ID: <472287.rc4346895214@nixpkgs.nixlore.dev>
In-Reply-To: <472287.rc2957375357@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.rc2957375357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r4346895214
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -111,7 +112,7 @@ lib.extendMkDerivation {
>            cargoDeps
>          else if cargoLock != null then
>            importCargoLock cargoLock
> -        else if args.cargoHash or null == null then
> +        else if cargoHash == null then

Including `cargoHash` in the set pattern do affect `buildRustPackage`'s `__functionArgs`, but that is intended as users can specify `cargoHash`.

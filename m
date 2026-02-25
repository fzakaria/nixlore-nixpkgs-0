From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Wed, 25 Feb 2026 07:41:41 +0000
Message-ID: <472287.rc2851389666@nixpkgs.nixlore.dev>
In-Reply-To: <472287.rc2652902876@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.rc2652902876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r2851389666
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -108,7 +109,7 @@ lib.extendMkDerivation {
>            cargoDeps
>          else if cargoLock != null then
>            importCargoLock cargoLock
> -        else if args.cargoHash or null == null then
> +        else if finalAttrs.cargoHash == null then

I'll look into this later in the day.

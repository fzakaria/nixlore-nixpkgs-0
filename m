From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: fix cargoDeps inherited attribute overriding
Date: Thu, 18 Dec 2025 11:47:11 +0000
Message-ID: <435239.rc2630727287@nixpkgs.nixlore.dev>
In-Reply-To: <435239.rc2428294045@nixpkgs.nixlore.dev>
References: <435239@nixpkgs.nixlore.dev> <435239.rc2428294045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435239#discussion_r2630727287
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -82,6 +78,8 @@ lib.extendMkDerivation {
>        RUSTFLAGS = "-C split-debuginfo=packed " + (args.RUSTFLAGS or "");
>      }
>      // {
> +      name = args.name or "${finalAttrs.pname}-${finalAttrs.version}";

The path change turns out to be inevitable due to how `rustPlatform.fetchCargoVendor` handle the names. It needs to add prefixes to its name, and changing this behavior results in mass rebuilds.

Luckly, we can keep our current simplification.

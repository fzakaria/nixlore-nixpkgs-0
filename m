From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: fix cargoDeps inherited attribute overriding
Date: Thu, 18 Dec 2025 11:26:11 +0000
Message-ID: <435239.rc2630665139@nixpkgs.nixlore.dev>
In-Reply-To: <435239.rc2428294045@nixpkgs.nixlore.dev>
References: <435239@nixpkgs.nixlore.dev> <435239.rc2428294045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435239#discussion_r2630665139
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

Second update:

You are right. Let's inherit `name`, `pname` and `version` from the main package's `finalAttrs` and specify custom name for `cargoDeps` only when `cargoDepsName` is specified non-`null`.

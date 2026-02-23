From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecosmic: init at 0.1-unstable-2026-01-21
Date: Mon, 23 Feb 2026 15:42:12 +0000
Message-ID: <493054.rc2841565943@nixpkgs.nixlore.dev>
In-Reply-To: <493054.rc2841445581@nixpkgs.nixlore.dev>
References: <493054@nixpkgs.nixlore.dev> <493054.rc2841445581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493054#discussion_r2841565943
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "IgKh";
> +    repo = "cutecosmic";
> +    rev = "8e584418f69eeeaee8574c4a48cc92ef27fd610e";
> +    hash = "sha256-jKiO+WlNHM1xavKdB6PrGd3HmTgnyL1vjh0Ps1HcWx4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {

`cargoHash` can be used in `rustPlatform.buildRustPackage`, but here we are using `stdenv.mkDerivation` thus the hash itself would be forwarded to the sandbox environment variables instead of creating proper `cargoDeps`
https://github.com/NixOS/nixpkgs/blob/cdd0a556d18bedff73b28da766ce4f8a3bee551e/pkgs/build-support/rust/build-rust-package/default.nix#L107-L133

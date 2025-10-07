From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 15:04:03 +0000
Message-ID: <432957.rc2410963263@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410602997@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410602997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410963263
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,157 @@ let
> [...]
> +        # Additional stdenv.mkDerivation arguments
> +        # such as nativeBuildInputs/buildInputs for postBuild dependencies.
> +        derivationArgs ? { },
> +
> +        # Placeholder name arguments.
> +        name ? null,
> +        pname ? null,
> +        version ? null,

They are passed directly to `stdenv.mkDerivation` if specified.

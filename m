From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topiary: add aws-lc
Date: Mon, 09 Nov 2026 15:28:32 +0000
Message-ID: <585268.rc4514481869@nixpkgs.nixlore.dev>
In-Reply-To: <585268.patch.7f4c3a697ba8@nixpkgs.nixlore.dev>
References: <585268@nixpkgs.nixlore.dev> <585268.patch.7f4c3a697ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585268#discussion_r4514481869
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topiary/package.nix b/pkgs/by-name/to/topiary/package.nix
> @@ -21,7 +23,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  ];
> +
> +  buildInputs = [
> +    aws-lc
> +  ];
> +
> +  env = {
> +    AWS_LC_SYS_USE_SYSTEM = 1;

this is already set by the `rustPlatform.cargoSetupHook`: https://github.com/NixOS/nixpkgs/blob/112ae63d8a9e7d4fff520c460e26b3c5274bb6d4/pkgs/build-support/rust/hooks/cargo-setup-hook.sh#L106

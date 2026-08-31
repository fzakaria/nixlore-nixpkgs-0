From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshell 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 08:34:25 +0000
Message-ID: <558109.rc3892883355@nixpkgs.nixlore.dev>
In-Reply-To: <558109.patch.d07f35fa448b@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev> <558109.patch.d07f35fa448b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109#discussion_r3892883355
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
> @@ -41,7 +41,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
>      # only build openshell-cli crate
>      substituteInPlace Cargo.toml \
> -      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
> +      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli", "crates/openshell-server"]'
> +  '';
> +
> +  postInstall = ''

This would install systemd unit on darwin too, consider gating it with `lib.optionalString stdenv.hostPlatform.isLinux`.

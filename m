From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-gateway-mesh: init at 4.1.3
Date: Thu, 26 Mar 2026 08:05:08 +0000
Message-ID: <501582.rc2993130123@nixpkgs.nixlore.dev>
In-Reply-To: <501582.patch.0a8686a247b3@nixpkgs.nixlore.dev>
References: <501582@nixpkgs.nixlore.dev> <501582.patch.0a8686a247b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501582#discussion_r2993130123
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  versionCheckHook,
> +  protobuf,
> +}:
> +rustPlatform.buildRustPackage rec {

Nit: `finalAttrs` is more commonly used [^1][^2]  instead of `rec` and is supported for `buildRustPackage` since https://github.com/NixOS/nixpkgs/pull/382550.

[^1]: On `master` 075bb50b: `grep -R "rustPlatform.buildRustPackage (finalAttrs" ./pkgs/by-name/ | wc -l` 2146
[^2]: On `master` 075bb50b: `grep -R "rustPlatform.buildRustPackage rec" ./pkgs/by-name/ | wc -l` 89

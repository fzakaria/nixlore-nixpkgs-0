From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshell 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 09:22:43 +0000
Message-ID: <558109.rc3893184659@nixpkgs.nixlore.dev>
In-Reply-To: <558109.rc3892883355@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev> <558109.rc3892883355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109#discussion_r3893184659
X-GitHub-Login: metakunt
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

I am currently testing the systemd service. I have removed it from the package as it has major flaws that I uncovered while testing.

I will likely do a downstream fix in home-manager that will set up the service correctly so that you can easily configure it.

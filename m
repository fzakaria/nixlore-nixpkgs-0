From: "metakunt" <metakunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshell 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 09:23:08 +0000
Message-ID: <558109.rc3893187301@nixpkgs.nixlore.dev>
In-Reply-To: <558109.rc3892932150@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev> <558109.rc3892932150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109#discussion_r3893187301
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
> @@ -39,9 +39,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      substituteInPlace Cargo.toml \
> -      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
> +      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli", "crates/openshell-server", "crates/openshell-driver-vm"]'
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/systemd/user
> +    cp ./deploy/deb/openshell-gateway.service $out/lib/systemd/user/openshell-gateway.service

I think so, but I have removed it according to the comment above.

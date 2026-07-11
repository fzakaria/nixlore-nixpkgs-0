From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 11 Jul 2026 10:15:37 +0000
Message-ID: <535285.rc3563937986@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3562931342@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3562931342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3563937986
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +  esphome,
> +}:
> +
> +let
> +  python = python3Packages.python.override {
> +    self = python;
> +    packageOverrides = self: super: {
> +      esphome-device-builder-frontend = super.buildPythonPackage (finalAttrs: {

I don't think we want non-reusable frontend packages in the package set. Scoping it to the local package is fine.

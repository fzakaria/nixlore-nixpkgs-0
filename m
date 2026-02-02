From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 02 Feb 2026 12:06:37 +0000
Message-ID: <458881.rc2754017709@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2754017709
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-audit/package.nix b/pkgs/by-name/ca/cargo-audit/package.nix
> @@ -7,43 +7,48 @@
> [...]
> -
> -  src = fetchCrate {
> -    inherit pname version;
> -    hash = "sha256-Ha2yVyu9331NaqiW91NEwCTIeW+3XPiqZzmatN5KOws=";
> +(rustPlatform.buildRustPackage.override {
> +  cargoBuildHook = rustPlatform.cargoBuildHook.overrideAttrs {
> +    propagatedBuildInputs = [ ];
>    };

Please do a proper override for this, [not overrideAttrs](https://github.com/NixOS/nixpkgs/blob/9c70851871712db8e43d60ca5074838cb3643af4/pkgs/README.md#overrideattrs-and-overridepythonattrs).  This would do the wrong thing if any other propagated build input was added to cargoBuildHook.

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Thu, 05 Mar 2026 19:08:16 +0000
Message-ID: <458881.rc2891700260@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2754017709@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2754017709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2891700260
X-GitHub-Login: RossSmyth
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

Not entirely sure what a "proper override" is, but I will take my best guess.

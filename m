From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Fri, 13 Mar 2026 19:39:14 +0000
Message-ID: <458881.rc2933388839@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2923453726@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2923453726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2933388839
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
> @@ -7,7 +7,12 @@
>    auditable-bootstrap,
>  }:
>  lib.extendMkDerivation {
> -  constructDrv = rustPlatform.buildRustPackage.override { cargo-auditable = auditable-bootstrap; };
> +  constructDrv = rustPlatform.buildRustPackage.override {
> +    cargo-auditable = auditable-bootstrap;
> +    cargoBuildHook = rustPlatform.cargoBuildHook.overrideAttrs {

Ok it now has `rustPlatform.cargoBuildHook.bootstrap`

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Thu, 12 Mar 2026 09:49:31 +0000
Message-ID: <458881.rc2923453726@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2923453726
X-GitHub-Login: alyssais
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

[No new uses of overrideAttrs in Nixpkgs please.](https://github.com/NixOS/nixpkgs/blob/9aa8fa66b104a46b7be979192b1fee4a11220d8d/pkgs/README.md#overrideattrs-and-overridepythonattrs).  An overridable parameter or a `cargoBuildHookWithoutAudit` would be alternatives.

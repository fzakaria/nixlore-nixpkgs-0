From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 18 Jan 2026 18:13:55 +0000
Message-ID: <458881.rc2702614686@nixpkgs.nixlore.dev>
In-Reply-To: <458881.r3675628065@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.r3675628065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2702614686
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -71,6 +75,7 @@ lib.extendMkDerivation {
>        checkFeatures ? buildFeatures,
>        useNextest ? false,
>        auditable ? !cargo-auditable.meta.broken,
> +      runCargoAudit ? auditable,

I'd prefer to avoid adding new functionality to `buildRustPackage` — over time we should be moving towards explicit, composable hooks.

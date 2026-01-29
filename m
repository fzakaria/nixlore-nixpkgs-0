From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Thu, 29 Jan 2026 12:06:07 +0000
Message-ID: <458881.rc2741314615@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2702614686@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2702614686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2741314615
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

If you really want it run by default, you could propagate it from `cargoBuildHook`.  Having `buildRustPackage` means, apart from other problems, that only the (large, but not complete) subset of Rust packages that use `buildRustPackage` would use it.  I'm not sure whether packages that don't use it currently use `cargo-auditable`, but they should — there's no reason for that to vary between `buildRustPackage` and not.

(That's the problem with `buildRustPackage` — we have two ways of doing things, and one of them `buildRustPackage` isn't suitable for some situations.)

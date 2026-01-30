From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Fri, 30 Jan 2026 20:00:08 +0000
Message-ID: <458881.rc2747799483@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2702614686@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2702614686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2747799483
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -71,6 +75,7 @@ lib.extendMkDerivation {
>        checkFeatures ? buildFeatures,
>        useNextest ? false,
>        auditable ? !cargo-auditable.meta.broken,
> +      runCargoAudit ? auditable,

I am aware of the hooks. But propagation doesn't really work well because it just results in infrec since this hook depends upon cargo-audit which requires cargo which requires the cargoBuildHook which would then propagate this hook...

Doing it via propagation would mean it can only be disabled via envars, which cannot solve infrec. I don't think it is possible to do this without `buildRustPackage` being aware of it. Since most Rust packages are packaged this way, blocking this change upon the like 5 packages that use the build hook individually feels not very useful. 

Yes there are two way, but most Rust packages use `buildRustPackage` by far. If folks care about the ones that do not use this hook they are of course allowed to add the hook to their derivation.

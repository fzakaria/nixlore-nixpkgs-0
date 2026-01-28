From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Wed, 28 Jan 2026 15:43:55 +0000
Message-ID: <458881.rc2737267530@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2702614686@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2702614686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2737267530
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

Ok, but then what is the path forward to actually using the hook? If it's not in `buildRustPackage` why would anyone manually add it to their packages? How else will we get new packages to easily have this hook added?

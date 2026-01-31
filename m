From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sat, 31 Jan 2026 15:08:34 +0000
Message-ID: <458881.rc2749662129@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2702614686@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2702614686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2749662129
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

> I am aware of the hooks. But propagation doesn't really work well because it just results in infrec since this hook depends upon cargo-audit which requires cargo which requires the cargoBuildHook which would then propagate this hook...

Cargo also uses buildRustPackage, so the infrec has to be solved in some way either way.  Whatever solution works for buildRustPackage should also work otherwise.

> Doing it via propagation would mean it can only be disabled via envars, which cannot solve infrec. I don't think it is possible to do this without `buildRustPackage` being aware of it.

You can override hooks.

> Since most Rust packages are packaged this way, blocking this change upon the like 5 packages that use the build hook individually feels not very useful.

Then we increase the divergence, and make it even more difficult to unify the two ways of packaging Cargo packages in future.  Doing something better than that feels "useful" to me.  It feels odd to me to argue that this is so important we need to enable it by default for 95% of packages immediately, but have no plan for the remaining 5%.

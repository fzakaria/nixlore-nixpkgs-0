From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nixfmt:_1.2.0_=E2=86=92_1.3.1?=
Date: Sat, 30 May 2026 23:25:23 +0000
Message-ID: <526158.rc3329455858@nixpkgs.nixlore.dev>
In-Reply-To: <526158.patch.dededefefa26@nixpkgs.nixlore.dev>
References: <526158@nixpkgs.nixlore.dev> <526158.patch.dededefefa26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526158#discussion_r3329455858
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt/package.nix b/pkgs/by-name/ni/nixfmt/package.nix
> @@ -2,27 +2,32 @@
> [...]
> +
>    raw-pkg = haskellPackages.callPackage ./generated-package.nix { };
>  in
>  lib.pipe raw-pkg [
> -  (overrideCabal overrides)
> +  (overrideCabal cabalOverrides)
>    justStaticExecutables
> +  (drv: drv.overrideAttrs lateOverrides)

When adding `versionCheckHook`, we must use `overrideAttrs`, because `haskell.lib.compose.overrideCabal` and the underlying `haskellPackages.mkDerivation` do not allow passing arbitrary derivation attrs like `nativeInstallCheckInputs`.[^1]

IMO fixing that is out of scope for this PR, and shouldn't block it either. But it's worth pointing out that this does not comply with [`pkgs/README`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs), which states `overrideAttrs` shouldn't be used at all within Nixpkgs[^2]

[^1]: I may find time to add some `installCheckPhase`-related inputs to `haskellPackages.mkDerivation`, which will allow a cleaner impl on our end. Just frustrating that we end up having to extend an overly-strict `mkDerivation`-wrapper to do something `overrideAttrs` makes trivial.
[^2]: personally I think that's a bit of an extreme knee-jerk reaction to some mis-use of `overrideAttrs`, but let's not get off topic. See also https://github.com/NixOS/nixpkgs-vet/issues/205

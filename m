From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nixfmt:_1.2.0_=E2=86=92_1.3.1?=
Date: Sun, 31 May 2026 14:55:18 +0000
Message-ID: <526158.rc3330394302@nixpkgs.nixlore.dev>
In-Reply-To: <526158.rc3329455858@nixpkgs.nixlore.dev>
References: <526158@nixpkgs.nixlore.dev> <526158.rc3329455858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526158#discussion_r3330394302
X-GitHub-Login: alyssais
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

> IMO fixing that is out of scope for this PR, and shouldn't block it either.

I agree.

> 2\. personally I think that's a bit of an extreme knee-jerk reaction to some mis-use of `overrideAttrs`, but let's not get off topic. See also https://github.com/NixOS/nixpkgs-vet/issues/205 [↩](#user-content-fnref-2-38e950df95659049ecd6aabea9169ddf)

I don't find this sort of drive-by complaint to be productive engagement with the issue.  The "knee-jerk reaction" you refer to was in fact a policy discussion that was open for months, and mooted repeatedly Matrix as well before the PR was opened.

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nixfmt:_1.2.0_=E2=86=92_1.3.1?=
Date: Sun, 31 May 2026 15:43:55 +0000
Message-ID: <526158.rc3330491136@nixpkgs.nixlore.dev>
In-Reply-To: <526158.rc3329455858@nixpkgs.nixlore.dev>
References: <526158@nixpkgs.nixlore.dev> <526158.rc3329455858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526158#discussion_r3330491136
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


> > 2\. personally I think that's a bit of an extreme knee-jerk reaction to some mis-use of `overrideAttrs`, but let's not get off topic.
> 
> I don't find this sort of drive-by complaint to be productive engagement with the issue.

Yes, apologies. I usually try to be more collaborative; on this occasion I let my frustration get the better of me.

>  The "knee-jerk reaction" you refer to was in fact a policy discussion that was open for months, and mooted repeatedly Matrix as well before the PR was opened.

To be clear, I agree with the policy in the general case. Especially the scenarios it explicitly lays out, where one package is overriding another package "at a distance".

I only take issue with its absolute/blanket wording, as I think there are still some valid use cases.

I'll try to avoid ranting to myself about it in comments. Instead, I'll try to make time to come up with a constructive proposal in an issue or PR.

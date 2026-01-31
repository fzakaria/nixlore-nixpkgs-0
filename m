From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sat, 31 Jan 2026 18:56:54 +0000
Message-ID: <458881.rc2749861880@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2702614686@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2702614686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2749861880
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

Am also open to hearing other views, BTW.  I just want to express my own, which are that we should not be doing things that make it harder to migrate away from `buildRustPackage`-like functions in favour of hooks at some point.

I'd also like to note from CONTRIBUTING.md:

> Comments on Pull Requests are considered non-blocking by default.
> Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
> A reviewer who submits a blocking review should be available for discussion and re-review.
> An abandoned review may be dismissed after reasonable time was given at the discretion of the merger.

So no blocking is happening from me here regardless. :)

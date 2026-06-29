From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Mon, 29 Jun 2026 00:26:36 +0000
Message-ID: <510169.rc3488786778@nixpkgs.nixlore.dev>
In-Reply-To: <510169.rc3104805788@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.rc3104805788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3488786778
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -109,6 +109,13 @@ rustPlatform.buildRustPackage.override
>        runHook postInstallCheck
>      '';
>  
> +    # Make sure our build rustc/cargo never make it into our runtime closure
> +    disallowedReferences = [
> +      rustPlatform.rust.cargo
> +      rustPlatform.rust.rustc

It's more a question of why would we want to recurse? It doesn't feel like a big deal but I assume `disallowedRequisites` is more expensive to check, and it looks like `disallowedReferences` is twice as common in nixpkgs. It's also conceivable that someone could try to build a cargo where the build cargo is unrelated to the build rustc (I don't know if that would successfully build but it's plausible) and so putting the build cargo in `disallowedReferences` feels safer than assuming having the build rustc in `disallowedRequisites` is sufficient.

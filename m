From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Thu, 14 May 2026 22:47:04 +0000
Message-ID: <510169.rc3244726814@nixpkgs.nixlore.dev>
In-Reply-To: <510169.rc3104805788@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.rc3104805788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3244726814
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

Is it? This is `disallowedReferences`, not `disallowedRequisites`, so it's only looking at direct dependencies. This line says we can't depend on the rustc wrapper, and the next line says we can't depend on the unwrapped rustc either.

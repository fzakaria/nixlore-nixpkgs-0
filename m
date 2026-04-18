From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Sat, 18 Apr 2026 07:38:30 +0000
Message-ID: <510169.rc3104805788@nixpkgs.nixlore.dev>
In-Reply-To: <510169.patch.126bd3b578fd@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.patch.126bd3b578fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3104805788
X-GitHub-Login: alyssais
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

This is redundant given the following line, I think?

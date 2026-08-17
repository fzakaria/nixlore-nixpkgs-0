From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip binaries in common locations
Date: Mon, 17 Aug 2026 06:08:28 +0000
Message-ID: <552718.rc3794141013@nixpkgs.nixlore.dev>
In-Reply-To: <552718.rc3790231637@nixpkgs.nixlore.dev>
References: <552718@nixpkgs.nixlore.dev> <552718.rc3790231637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552718#discussion_r3794141013
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -96,6 +96,12 @@ stdenv.mkDerivation (
>        runHook postInstall
>      '';
>  
> +    stripDebugList = [
> +      "library/${attrs.pname}/libs"
> +      # Note: this is non-standard, but some packages do place binaries here via custom install logic (e.g. via install.libs.R)
> +      "library/${attrs.pname}/bin"

We may as well put it in since we know it happens, even if rare.

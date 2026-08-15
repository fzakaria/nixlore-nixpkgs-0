From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip binaries in common locations
Date: Sat, 15 Aug 2026 20:46:28 +0000
Message-ID: <552718.rc3790231637@nixpkgs.nixlore.dev>
In-Reply-To: <552718.patch.cef26c7c61d5@nixpkgs.nixlore.dev>
References: <552718@nixpkgs.nixlore.dev> <552718.patch.cef26c7c61d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552718#discussion_r3790231637
X-GitHub-Login: TomaSajt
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

Should I keep this here? Or is it not worth it?

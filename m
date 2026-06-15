From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Mon, 15 Jun 2026 17:02:14 +0000
Message-ID: <527809.rc3415192072@nixpkgs.nixlore.dev>
In-Reply-To: <527809.patch.48333596ce44@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.patch.48333596ce44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3415192072
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -120,44 +151,57 @@ buildNpmPackage rec {
> [...]
> +    inherit wayland-idle-helper;
> +
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (nix-update-script { attrPath = "super-productivity"; })
> +      (nix-update-script {
> +        attrPath = "super-productivity.wayland-idle-helper";
> +        extraArgs = [ "--version=skip" ];
> +      })

`nix-update` has a `--subpackage` flag, where you can specify `wayland-idle-helper` which should (in theory) cause it to also be updated.
So you don't have to do this sequencing thingy

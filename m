From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: add updateScript
Date: Wed, 30 Jul 2025 14:25:41 +0000
Message-ID: <429483.rc2242890608@nixpkgs.nixlore.dev>
In-Reply-To: <429483.rc2242165680@nixpkgs.nixlore.dev>
References: <429483@nixpkgs.nixlore.dev> <429483.rc2242165680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429483#discussion_r2242890608
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
> @@ -72,7 +75,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.tests = { inherit (nixosTests) sudo; };
> +  passthru = {
> +    tests = { inherit (nixosTests) sudo; };
> +    updateScript = genericUpdater {
> +      versionLister = writeShellScript "sudo-versionLister" ''
> +        ${lib.getExe curl} -sL https://www.sudo.ws/dist | grep -Po 'href="sudo-\K[\w.]*(?=\.tar\.gz")'
> +      '';
> +    };

Sadly it is; it filters out the versions that contain `p`.

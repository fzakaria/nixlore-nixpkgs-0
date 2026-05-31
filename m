From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: enable strictDeps, add versionCheckHook, add manpages
Date: Sun, 31 May 2026 13:46:17 +0000
Message-ID: <509354.rc3330302817@nixpkgs.nixlore.dev>
In-Reply-To: <509354.patch.e9dd23201e34@nixpkgs.nixlore.dev>
References: <509354@nixpkgs.nixlore.dev> <509354.patch.e9dd23201e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509354#discussion_r3330302817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
> @@ -87,11 +115,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    lib.optionalString withManpages ''
> +      mkdir -p $man
> +      mv $out$man/* $man
> +    ''
> +    + ''
> +      mv $out$out/* $out
> +      rm -r $out/nix
> +    '';

This is probably due to the build system prepending installPrefix twice.

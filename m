From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: update build scrpit to sync format with yarn-berry.fetchYarnBerryDeps
Date: Thu, 16 Oct 2025 21:05:08 +0000
Message-ID: <438960.rc2437465684@nixpkgs.nixlore.dev>
In-Reply-To: <438960.patch.7087390a90cc@nixpkgs.nixlore.dev>
References: <438960@nixpkgs.nixlore.dev> <438960.patch.7087390a90cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438960#discussion_r2437465684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -33,6 +33,16 @@ let
> [...]
> +    version = electron.version;
> +    src = electron.dist;
> +    nativeBuildInputs = [ zip ];
> +    buildPhase = ''
> +      zip --recurse-paths - . > $out
> +    '';
> +    dontInstall = true;
> +  };

Why do we need the extra derivation? Can't we zip the directory to the final path directly?

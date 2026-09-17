From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 17 Sep 2026 18:49:06 +0000
Message-ID: <560021.rc4040347966@nixpkgs.nixlore.dev>
In-Reply-To: <560021.rc3980725756@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev> <560021.rc3980725756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#discussion_r4040347966
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
> @@ -37,21 +37,16 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "strawberrymusicplayer";
> -    repo = "strawberry";
> -    rev = finalAttrs.finalPackage.version;
> -    hash = "sha256-FI+lyVx9x82o2HZ9YysIlPsSAl94YUD8nrHP0HsmO2E=";
> +  # Use the upstream release tarball rather than the GitHub source archive: the
> +  # release .tar.xz ships a pre-generated src/apicredentials.h containing the

@oliverpool apicredentials.h isn't important to basic operation of the app, since it technically contains secrets and is meant for users to potentially add this file themselves to put their own values in, I've removed it and users can add a postPatch phase to build their own credentials into the app.

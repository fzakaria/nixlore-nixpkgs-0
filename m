From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 10 Sep 2026 16:56:20 +0000
Message-ID: <560021.rc3981521803@nixpkgs.nixlore.dev>
In-Reply-To: <560021.rc3980725756@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev> <560021.rc3980725756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#discussion_r3981521803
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

ok I'm just cp'ing the apicredentials.h file in the postPatch phase because it's generated from a .in file and a .patch didn't seem appropriate. Happy to adjust this as you see fit, lmk!

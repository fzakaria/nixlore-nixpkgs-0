From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 10 Sep 2026 16:30:45 +0000
Message-ID: <560021.rc3981298436@nixpkgs.nixlore.dev>
In-Reply-To: <560021.rc3980725756@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev> <560021.rc3980725756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#discussion_r3981298436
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

@oliverpool I felt the same way about not using the source repo, however my thought was that using just the apicredentials.h file would be as dangerous (without checking it each time). I can bring the apicredentials.h file as-set currently into the package, it has encrypted data in it which I don't have a decryption key for but maybe that's good enough and not as much of a risk.

From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 10 Sep 2026 15:28:39 +0000
Message-ID: <560021.rc3980725756@nixpkgs.nixlore.dev>
In-Reply-To: <560021.patch.df59774fabab@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev> <560021.patch.df59774fabab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#discussion_r3980725756
X-GitHub-Login: oliverpool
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

I think this is not ideal: https://en.wikipedia.org/wiki/XZ_Utils_backdoor#:~:text=This%20modified%20file%20was%20not%20present%20in%20the%20git%20repository%3B%20it%20was%20only%20available%20from%20tar%20files

Those credentials are clearly not secret (they can be recovered from the binary), so I don't really get, why they are not included in the original source.
I think that a `.patch` re-introducing this file would be better...

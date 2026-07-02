From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sharedmem: migrate to pyproject
Date: Thu, 02 Jul 2026 07:42:00 +0000
Message-ID: <537709.rc3511299000@nixpkgs.nixlore.dev>
In-Reply-To: <537709.patch.b5dfc33f8168@nixpkgs.nixlore.dev>
References: <537709@nixpkgs.nixlore.dev> <537709.patch.b5dfc33f8168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537709#discussion_r3511299000
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sharedmem/default.nix b/pkgs/development/python-modules/sharedmem/default.nix
> @@ -2,26 +2,33 @@
> [...]
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "c654a6bee2e2f35c82e6cc8b6c262fcabd378f5ba11ac9ef71530f8dabb8e2f7";
> +    inherit (finalAttrs) pname version;

Do not inherit pname #277994

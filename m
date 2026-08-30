From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torrequest: migrate to pyproject
Date: Sun, 30 Aug 2026 13:52:54 +0000
Message-ID: <558011.rc3889547847@nixpkgs.nixlore.dev>
In-Reply-To: <558011.patch.3758549ff129@nixpkgs.nixlore.dev>
References: <558011@nixpkgs.nixlore.dev> <558011.patch.3758549ff129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558011#discussion_r3889547847
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torrequest/default.nix b/pkgs/development/python-modules/torrequest/default.nix
> @@ -2,22 +2,27 @@
> [...]
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;

could you fix pname to `pname = "torrequest";`?

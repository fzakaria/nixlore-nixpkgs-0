From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libxc: init at 7.0.0
Date: Fri, 19 Dec 2025 14:09:11 +0000
Message-ID: <471599.rc2635217373@nixpkgs.nixlore.dev>
In-Reply-To: <471599.rc2635173805@nixpkgs.nixlore.dev>
References: <471599@nixpkgs.nixlore.dev> <471599.rc2635173805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471599#discussion_r2635217373
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxc/python.nix b/pkgs/by-name/li/libxc/python.nix
> @@ -0,0 +1,37 @@
> [...]
> +    nativeBuildInputs
> +    ;
> +
> +  pyproject = true;
> +
> +  preConfigure = ''
> +    export CMAKE_POLICY_VERSION_MINIMUM=3.5
> +  '';

No, unfortunately nothing here really works like it seems. The cmake is not the top-level nixpkgs cmake, but the python cmake package. Cmake is called by `setup.py` via the cmake python bindings and does not respect the `cmakeFlags` attribute. It does, however, respect the environment variable.

The patch is a better way and I'm fetching that one now in the top-level libxc and inherit that in the python package.

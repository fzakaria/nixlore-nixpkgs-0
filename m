From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Packaged sglauncher from SGDE
Date: Wed, 15 Oct 2025 15:00:21 +0000
Message-ID: <452256.rc2432920011@nixpkgs.nixlore.dev>
In-Reply-To: <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev> <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256#discussion_r2432920011
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgs.pkg-config ];
> +  buildInputs = [ pkgs.gtk3 ];
> +
> +  buildPhase = ''
> +    cd ./src
> +    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
> +  '';

```suggestion
preBuild = ''
    cd src
  '';
```
The buildPhase can be simplified since gnumake and bash are available 
by default in stdenv. Also, we only need to change directories, which 
is exactly what preBuild is for.

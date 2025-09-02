From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11.persistenced: fix build
Date: Tue, 02 Sep 2025 19:56:30 +0000
Message-ID: <439514.rc2317026775@nixpkgs.nixlore.dev>
In-Reply-To: <439514.patch.575a7b2687f2@nixpkgs.nixlore.dev>
References: <439514@nixpkgs.nixlore.dev> <439514.patch.575a7b2687f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439514#discussion_r2317026775
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
> @@ -19,8 +21,21 @@ stdenv.mkDerivation {
>      inherit sha256;
>    };
>  
> -  nativeBuildInputs = [ m4 ];
> -  buildInputs = [ libtirpc ];
> +  configurePhase = ''
> +    runHook preConfigure
> +    export LIBRARY_PATH="${glibc}/lib"

Can we not use `env` for this?

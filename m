From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 03:42:14 +0000
Message-ID: <480103.rc2700601248@nixpkgs.nixlore.dev>
In-Reply-To: <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700601248
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,161 @@
> [...]
> -        --yes \
> -        --install-desktop-dir=$out/share/applications \
> -        --install-mime-dir=$out/share/mime \
> -        --install-icons-dir=$out/share/icons/hicolor \
> -        --no-bin-launcher \
> -        --no-remove"
> +  profile = lib.optionalString cudaSupport ''
> +    export LD_LIBRARY_PATH=${libtensorflow-gpu}/lib

Why not simply put this with the other CUDA packages into the targetPkgs? It should discover the lib by itself like it does on global-FHS distros.

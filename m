From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 09:14:39 +0000
Message-ID: <480103.rc2700800130@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2700601248@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2700601248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700800130
X-GitHub-Login: kulczwoj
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

When it's not set like this, then `libtensorflow-cpu` shipped with PixInsight takes precedence

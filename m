From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sat, 03 Jan 2026 16:00:55 +0000
Message-ID: <475728.rc2658996810@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656011177@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656011177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2658996810
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    echo "Building libscanmem..."
> +    mkdir -p libpince/libscanmem
> +    cd libscanmem-PINCE
> +    cmake -DCMAKE_BUILD_TYPE=Release .

this lib is a fork of the regular libscanmem with pince specific patches, imo it's better to just have it pull and build off the submodule.

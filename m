From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappimage: add dev output
Date: Wed, 24 Jun 2026 13:15:20 +0000
Message-ID: <524183.rc3467353899@nixpkgs.nixlore.dev>
In-Reply-To: <524183.patch.96cba1fec038@nixpkgs.nixlore.dev>
References: <524183@nixpkgs.nixlore.dev> <524183.patch.96cba1fec038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524183#discussion_r3467353899
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -69,6 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUSE_SYSTEM_XZ=1"
>    ];
>  
> +  postFixup = ''
> +    substituteInPlace $dev/lib/cmake/libappimage/libappimageTargets.cmake \
> +      --replace-fail "$out" "$dev"
> +  '';

Is this still needed after the patch? Also, I haven't tested this, but I suspect the substitution may be a little too aggressive - you don't want to replace $out paths that point to actual $out components, such as the libraries..

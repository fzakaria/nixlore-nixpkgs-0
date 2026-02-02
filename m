From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Mon, 02 Feb 2026 13:12:56 +0000
Message-ID: <482629.rc2754272415@nixpkgs.nixlore.dev>
In-Reply-To: <482629.rc2754193534@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev> <482629.rc2754193534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#discussion_r2754272415
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
> @@ -8,18 +8,23 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ readline ];
>  
> +  # This prevents CMake from trying to download googletest during the build
> +  cmakeFlags = [
> +    "-DABC_SKIP_TESTS=ON"
> +  ];

Done. I can look into this.

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: init at 0-unstable-2025-11-20
Date: Sun, 23 Nov 2025 07:07:08 +0000
Message-ID: <464135.rc2553833995@nixpkgs.nixlore.dev>
In-Reply-To: <464135.patch.9d4537058e73@nixpkgs.nixlore.dev>
References: <464135@nixpkgs.nixlore.dev> <464135.patch.9d4537058e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464135#discussion_r2553833995
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +        xorg.libX11
> +        xorg.libXcursor
> +        xorg.libXi
> +        xorg.libXrandr
> +      ];
> +    in
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      patchelf --add-rpath ${lib.makeLibraryPath runtimeDependencies} $out/bin/par-lang

can they be linked to if included in `buildInputs`?

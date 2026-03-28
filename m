From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 1.2.2-unstable-2026-04-21
Date: Sat, 28 Mar 2026 16:55:43 +0000
Message-ID: <501041.rc3005045888@nixpkgs.nixlore.dev>
In-Reply-To: <501041.rc3004827675@nixpkgs.nixlore.dev>
References: <501041@nixpkgs.nixlore.dev> <501041.rc3004827675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501041#discussion_r3005045888
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    carla
> +  ]
> +  ++ lib.optionals withWine [
> +    glibc_multi
> +    winePackages
> +  ];
> +
> +  patches = [

The wine patch is nix package specific.
The gigplayer patch is fixing an issue with the build process that only manifests in nix but can probably be upstreamed, but I don't have much experience with cmake so I don't know if this patch will be accepted into LMMS. This issue can also be solved in a crude way by manually patching the path to libgig in the built binary but I opted for a patch.

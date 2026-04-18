From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Sat, 18 Apr 2026 09:26:13 +0000
Message-ID: <510027.rc3104932212@nixpkgs.nixlore.dev>
In-Reply-To: <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev> <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#discussion_r3104932212
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -2,38 +2,62 @@
> [...]
> +    wayland
>    ];
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  postInstall = lib.optionalString stdenv.targetPlatform.isLinux ''
> +    wrapProgram $out/bin/emissary-cli \
> +      --prefix LD_LIBRARY_PATH : ${

You probably want to use patchelf here instead of messing with LD_LIBRARY_PATH.

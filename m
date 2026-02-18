From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoat-desktop: 1.2.0 -> 1.3.0
Date: Wed, 18 Feb 2026 19:37:00 +0000
Message-ID: <491847.rc2824099292@nixpkgs.nixlore.dev>
In-Reply-To: <491847.patch.8b62d44e8715@nixpkgs.nixlore.dev>
References: <491847@nixpkgs.nixlore.dev> <491847.patch.8b62d44e8715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491847#discussion_r2824099292
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
> @@ -20,20 +20,19 @@ let
> [...]
> +    hash = "sha256-vMXnBniA0wyoK7Pe13h/yHtf8ky59ts4VQb9k7KuUCE=";
>    };
>  
>    postPatch = ''
>      # Disable auto-updates
> -    substituteInPlace src/main.ts \
> -      --replace-fail "updateElectronApp();" ""
> +    sed -i '/updateElectronApp([^)]*)/d' src/main.ts

https://github.com/stoatchat/for-desktop/commit/7d2f296ca72bbd7ad694c66a917d47067f883fc5

This commit added a notification to the update function, resulting in build failure with substitute, it now just removes the whole function using regex

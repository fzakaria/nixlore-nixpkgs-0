From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: 0.31.0 -> 0.39.3
Date: Thu, 02 Jul 2026 16:03:23 +0000
Message-ID: <537843.rc3514478326@nixpkgs.nixlore.dev>
In-Reply-To: <537843.patch.0f6ad288ba28@nixpkgs.nixlore.dev>
References: <537843@nixpkgs.nixlore.dev> <537843.patch.0f6ad288ba28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537843#discussion_r3514478326
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
> @@ -3,68 +3,61 @@
> [...]
> +    hash = "sha256-ByszLd5y0J9hHjG/ZNVuXzC+tdTdQbBortuyxIFoXdQ=";
>    };
>  
>    # Delete vendor directory to regenerate it consistently across platforms
> +  # go.mod requires Go 1.26.4 but nixpkgs has Go 1.26.x
>    postPatch = ''
>      rm -rf vendor
> +    substituteInPlace go.mod --replace-fail 'go 1.26.4' 'go 1.26'

Is go this sensitive for the patch version? It built for me on x86_64-linux when I removed this line.

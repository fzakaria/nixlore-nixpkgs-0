From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Wed, 11 Feb 2026 16:51:31 +0000
Message-ID: <480680.rc2794382231@nixpkgs.nixlore.dev>
In-Reply-To: <480680.rc2789315768@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.rc2789315768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2794382231
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -2,54 +2,134 @@
> [...]
> +    webkitgtk_4_1
>    ];
>  
> -  installPhase = ''
> +  postBuild = lib.optionalString isDesktopVariant ''
> +    install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/src-tauri/libs
> +    mkdir -p ./frontend/src-tauri/runtime/
> +    ln -s ${jre} ./frontend/src-tauri/runtime/jre

I don't want to bother with it for now, but I can take a look at it in a different PR in the future.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Tue, 10 Feb 2026 17:31:28 +0000
Message-ID: <480680.rc2789315768@nixpkgs.nixlore.dev>
In-Reply-To: <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2789315768
X-GitHub-Login: SuperSandro2000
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

Can we use a minimal jre with only the modules we need? IIRC jdeps can help with finding the modules.

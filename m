From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 00:24:27 +0000
Message-ID: <456702.rc2476064124@nixpkgs.nixlore.dev>
In-Reply-To: <456702.rc2476057980@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.rc2476057980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2476064124
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  preFixup = ''
> +    DIST_PATH=$(realpath $out/share/${pname}/dist)
> +    gappsWrapperArgs+=(
> +      --set FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf"
> +      --set TAURI_DIST_DIR "$DIST_PATH"
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
> +      --set WEBKIT_DISABLE_DMABUF_RENDERER 1
> +      --set GDK_BACKEND x11

that was from me trying to make the UI not super slow, it didn't work so I'll get rid of that, my apologies

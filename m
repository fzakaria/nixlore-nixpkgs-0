From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Wed, 07 Oct 2026 15:36:20 +0000
Message-ID: <560225.rc4208813366@nixpkgs.nixlore.dev>
In-Reply-To: <560225.r5444622935@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev> <560225.r5444622935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#discussion_r4208813366
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/wrapper.bash b/pkgs/by-name/we/wechat/wrapper.bash
> @@ -0,0 +1,56 @@
> [...]
> +            printf "%.12g %.12g\n", scale * dpi, scale
> +          }
> +        ')
> +    read -r QT_FONT_DPI GDK_DPI_SCALE <<< "$scale_settings"
> +    export QT_FONT_DPI GDK_DPI_SCALE
> +    export QT_SCALE_FACTOR=1 GDK_SCALE=1
> +    ;;
> +esac

`QT_QPA_PLATFORM=wayland wechat` might work without any X11 workarounds. I guess here `scale_settings` should be under `xcb*)` branch?

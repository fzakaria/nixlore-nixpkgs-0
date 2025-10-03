From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Fri, 03 Oct 2025 11:25:35 +0000
Message-ID: <431371.rc2401580175@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2401516624@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2401516624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2401580175
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    rm -f $out/libexec/dingtalk/{libGLES*,libgtk-x11-2.0.so.*,libharfbuzz*,libicu*,libidn2*,libjpeg*,libm.so.*,libnghttp2*}
> +    rm -f $out/libexec/dingtalk/{libpango-1.0.*,libpangocairo-1.0.*,libpangoft2-1.0.*,libpcre2*,libpng*,libpsl*,libQt5*,libssh2*}
> +    rm -f $out/libexec/dingtalk/{libstdc++.so.6,libstdc++*,libunistring*,libvk*,libvulkan*,libxcb*,libz*}
> +    rm -rf $out/libexec/dingtalk/{engines-1_1,imageformats,platform*,swiftshader,xcbglintegrations}
> +    rm -rf $out/libexec/dingtalk/Resources/{i18n/tool/*.exe,qss/mac}
> +
> +    # Explicitly preserve the gtkglext library that the application needs
> +    # This is the bundled version that works with the application

> gnome2 is outdated software and openssl_1_1 is insecure. (...)

To avoid direct dependencies on outdated libraries such as openssl_1_1, I also took care of the related ones like these, which may be marked as `INSECURE` in the future

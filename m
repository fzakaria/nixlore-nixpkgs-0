From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 23:32:56 +0000
Message-ID: <431371.rc2393058771@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2391166676@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2391166676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393058771
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +      "''${qtWrapperArgs[@]}" \
> +      --chdir $out/libexec \
> +      --unset WAYLAND_DISPLAY \
> +      --prefix LD_PRELOAD : "$out/libexec/libcef.so" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
> +
> +    # Install icon
> +    install -Dm644 $out/libexec/Resources/image/common/about/logo.png $out/share/pixmaps/dingtalk.png

Like this?
```
mkdir -p $out/share/icons/hicolor/512x512/apps
install -Dm644 $out/libexec/dingtalk/Resources/image/common/about/logo.png $out/share/icons/hicolor/512x512/apps/dingtalk.png
```

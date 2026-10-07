From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Wed, 07 Oct 2026 12:33:19 +0000
Message-ID: <560225.rc4206910885@nixpkgs.nixlore.dev>
In-Reply-To: <560225.patch.ea41ebe3e788@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev> <560225.patch.ea41ebe3e788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#discussion_r4206910885
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
> @@ -1,30 +1,188 @@
> [...]
> +    makeShellWrapper "$out/opt/wechat/wechat" "$out/bin/wechat" \
> +      "''${gappsWrapperArgs[@]}" \
> +      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
> +      --set NIX_REDIRECTS "/usr/bin/lsblk=${lib.getExe' util-linuxMinimal "lsblk"}" \
> +      --set XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
> +      --set XLOCALEDIR "${libx11}/share/X11/locale" \
> +      --set-default QT_AUTO_SCREEN_SCALE_FACTOR "1" \
> +      --run ". ${finalAttrs.passthru.wrapperScript}"

Then I think the file should at least have a shebang line?

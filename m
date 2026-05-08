From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn-bin: init at 4.8.15.4
Date: Fri, 08 May 2026 19:14:22 +0000
Message-ID: <517679.rc3210809979@nixpkgs.nixlore.dev>
In-Reply-To: <517679.patch.228ad73002e3@nixpkgs.nixlore.dev>
References: <517679@nixpkgs.nixlore.dev> <517679.patch.228ad73002e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517679#discussion_r3210809979
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn-bin/package.nix b/pkgs/by-name/am/amnezia-vpn-bin/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +      --set QML2_IMPORT_PATH "$out/share/amnezia-vpn/service/qml" \
> +      --set QT_PLUGIN_PATH "$out/share/amnezia-vpn/service/plugins" \
> +      --set QT_QPA_PLATFORM_PLUGIN_PATH "$out/share/amnezia-vpn/service/plugins/platforms" \
> +      --set QTDIR "$out/share/amnezia-vpn/service" \
> +      --set CQT_PKG_ROOT "$out/share/amnezia-vpn/service"
> +
> +    substituteInPlace $out/share/amnezia-vpn/AmneziaVPN.service \
> +      --replace-fail "ExecStart=/opt/AmneziaVPN/service/AmneziaVPN-service.sh" "ExecStart=$out/bin/AmneziaVPN-service" \

Please don't put absolute store paths in `Exec` and `Icon` in [xdg desktop entries](https://specifications.freedesktop.org/desktop-entry-spec/latest/). Desktop environments like GNOME tend to _copy_ such files to `~/.config/autostart` when they are marked for automatic startup. Since these copies don't get their own gcroot their store path references will go inevitably go stale. Please use the basename of executables (assuming its available in `$out/bin/` and `$PATH`) and icons (`$out/share/{pixmap,icons}`) instead.

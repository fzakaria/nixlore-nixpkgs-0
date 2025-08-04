From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Mon, 04 Aug 2025 13:32:26 +0000
Message-ID: <430904.rc2251514069@nixpkgs.nixlore.dev>
In-Reply-To: <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2251514069
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/equeim/xfce4-alsa-plugin";
> +    description = "Simple ALSA volume control for xfce4-panel";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ProxyVT ];
> +    teams = [ teams.xfce ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/equeim/xfce4-alsa-plugin";
    description = "Simple ALSA volume control for xfce4-panel";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ ProxyVT ];
    teams = [ lib.teams.xfce ];
  };
```
1. `with lib` was used and abused in the past, and its usage is now frowned upon
2. licenses.gpl3 (the Nix variable, not the license itself) is deprecated, you now must specify gpl3Only (-only) or gpl3Plus (-or-later). Same applies to other variants and revisions of GPL

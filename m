From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-alsa-plugin: init at 0.4.0
Date: Mon, 04 Aug 2025 13:36:20 +0000
Message-ID: <430904.rc2251526815@nixpkgs.nixlore.dev>
In-Reply-To: <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
References: <430904@nixpkgs.nixlore.dev> <430904.patch.280275e010e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430904#discussion_r2251526815
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    libxfce4ui
> +    libxfce4util
> +  ];
> +
> +  passthru.updateScript = gitUpdater {
> +    url = "https://github.com/equeim/xfce4-alsa-plugin";
> +    rev-prefix = "xfce4-alsa-plugin-";
> +  };

1. The tags don't have an `xfce4-alsa-plugin-` prefix. 
2. Since the source is fetchFromGitHub, a simple nix-update-script can be used:
```suggestion
  passthru.updateScript = nix-update-script { };
```

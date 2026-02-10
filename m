From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: abort when encountering unknown xorg drivers
Date: Tue, 10 Feb 2026 19:18:05 +0000
Message-ID: <486149.rc2789784810@nixpkgs.nixlore.dev>
In-Reply-To: <486149.patch.340571109101@nixpkgs.nixlore.dev>
References: <486149@nixpkgs.nixlore.dev> <486149.patch.340571109101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486149#discussion_r2789784810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -861,7 +862,11 @@ in
>          assertion = cfg.upscaleDefaultCursor -> cfg.dpi != null;
>          message = "Specify `config.services.xserver.dpi` to upscale the default cursor.";
>        }
> -    ];
> +    ]
> +    ++ map (driver: {
> +      assertion = builtins.elem driver (builtins.catAttrs "name" cfg.drivers);
> +      message = "Unknown X11 driver ‘${driver}’ specified in `videoDriver(s)`.";

```suggestion
      message = "Unknown X11 driver ‘${driver}’ specified in `services.xserver.videoDrivers`.";
```

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Mon, 15 Sep 2025 09:17:59 +0000
Message-ID: <443059.rc2348365905@nixpkgs.nixlore.dev>
In-Reply-To: <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev> <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#discussion_r2348365905
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = {
> +    description = "Resources monitor - Plasma 6 widget";
> +    longDescription = ''
> +      Plasmoid for monitoring CPU, memory, network traffic, GPUs and disks IO.
> +    '';
> +    license = lib.licenses.gpl3Only;
> +    homepage = "https://github.com/orblazer/plasma-applet-resources-monitor/";
> +    maintainers = with lib.maintainers; [ EntranceJew ];

```suggestion
    maintainers = with lib.maintainers; [ EntranceJew ];
    inherit (kdePackages.kwindowsystem.meta) platforms;
```
example: https://github.com/NixOS/nixpkgs/blob/c23193b943c6c689d70ee98ce3128239ed9e32d1/pkgs/by-name/pl/plasma-panel-colorizer/package.nix#L48

`meta.platforms` is necessary to have the package cached by Hydra, otherwise users will have to compile it locally

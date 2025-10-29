From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 29 Oct 2025 18:56:23 +0000
Message-ID: <456521.rc2474837331@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2474837331
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,626 @@
> [...]
> +    name = "pterodactyl-panel-setup";
> +    runtimeInputs = [
> +      pkgs.coreutils
> +      pkgs.replace-secret
> +      php
> +    ];
> +    text = ''
> +      install -D -m 640 -o ${cfg.user} -g ${cfg.group} ${

```suggestion
      install -Dm640 -o ${cfg.user} -g ${cfg.group} ${
```

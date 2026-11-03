From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: deprecate jack.enable
Date: Tue, 03 Nov 2026 15:52:03 +0000
Message-ID: <582717.rc4457059324@nixpkgs.nixlore.dev>
In-Reply-To: <582717.patch.77605d42767c@nixpkgs.nixlore.dev>
References: <582717@nixpkgs.nixlore.dev> <582717.patch.77605d42767c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582717#discussion_r4457059324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -393,6 +393,8 @@ in
>        }
>      ];
>  
> +    warnings = lib.optional cfg.jack.enable "`services.pipewire.jack.enable` is deprecated, because it introduces global impurities. Use the `pw-jack` wrapper from `pipewire.jack` where necessary instead.";

```suggestion
    warnings = lib.optional cfg.jack.enable "`services.pipewire.jack.enable` is deprecated, because it introduces global impurity through LD_LIBRARY_PATH. Use the `pw-jack` wrapper from `pipewire.jack` where necessary instead.";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xray: fix TUN functionality with DeviceAllow
Date: Sun, 08 Feb 2026 03:44:23 +0000
Message-ID: <482023.rc2778453672@nixpkgs.nixlore.dev>
In-Reply-To: <482023.patch.00ca95ae5a64@nixpkgs.nixlore.dev>
References: <482023@nixpkgs.nixlore.dev> <482023.patch.00ca95ae5a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482023#discussion_r2778453672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -75,32 +65,33 @@ with lib;
> [...]
>        assertions = [
>          {
>            assertion = (cfg.settingsFile == null) != (cfg.settings == null);
>            message = "Either but not both `settingsFile` and `settings` should be specified for xray.";
>          }
>        ];
>  
> +      system.activationScripts.xray-config-test = ''

I don't think this should be an activation script. If it cannot run in the sandbox, we sadly need to remove it.

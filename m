From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xray: fix TUN functionality with DeviceAllow
Date: Sun, 08 Feb 2026 04:38:27 +0000
Message-ID: <482023.rc2778557223@nixpkgs.nixlore.dev>
In-Reply-To: <482023.rc2778453672@nixpkgs.nixlore.dev>
References: <482023@nixpkgs.nixlore.dev> <482023.rc2778453672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482023#discussion_r2778557223
X-GitHub-Login: SaltedFishesNG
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

In short, once the configuration includes tun, Xray will attempt to access tun, and the sandbox simply lacks this permission.

I have already mentioned this point previously.

From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xray: fix TUN functionality with DeviceAllow
Date: Fri, 06 Feb 2026 01:10:53 +0000
Message-ID: <482023.rc2771798999@nixpkgs.nixlore.dev>
In-Reply-To: <482023.rc2771794551@nixpkgs.nixlore.dev>
References: <482023@nixpkgs.nixlore.dev> <482023.rc2771794551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482023#discussion_r2771798999
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -75,9 +75,6 @@ with lib;
>            pkgs.writeTextFile {
>              name = "xray.json";
>              text = builtins.toJSON cfg.settings;
> -            checkPhase = ''
> -              ${cfg.package}/bin/xray -test -config $out

Xray lacks permission to access the tun device, so when tun is enabled, it will inevitably fail the check.

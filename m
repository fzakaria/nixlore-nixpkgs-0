From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/systemd: add many Varlink APIs since v260
Date: Sun, 21 Jun 2026 17:24:06 +0000
Message-ID: <533730.rc3448794136@nixpkgs.nixlore.dev>
In-Reply-To: <533730.patch.1fc433dc5174@nixpkgs.nixlore.dev>
References: <533730@nixpkgs.nixlore.dev> <533730.patch.1fc433dc5174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533730#discussion_r3448794136
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
> @@ -157,6 +157,10 @@ in
>      boot.initrd.systemd = lib.mkIf initrdCfg.enable {
>        additionalUpstreamUnits = [
>          "systemd-repart.service"
> +        # Varlink APIs

Please add a comment here that other varlink APIs might also work in initrd, but have not been tested. So people don't wonder why only the repart ones are here.

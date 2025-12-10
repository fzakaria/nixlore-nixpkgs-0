From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Wed, 10 Dec 2025 10:39:14 +0000
Message-ID: <465963.rc2606117958@nixpkgs.nixlore.dev>
In-Reply-To: <465963.rc2605164670@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.rc2605164670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2606117958
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -71,11 +84,6 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    # expose cockpit-bridge system-wide
> -    environment.systemPackages = [ cfg.package ];

This was needed before because Cockpit was not able to auto-detect its own binaries.
However, now with `--with-default-session-path=${placeholder "out"}/bin` this is not needed anymore.

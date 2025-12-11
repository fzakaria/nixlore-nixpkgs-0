From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Thu, 11 Dec 2025 09:44:24 +0000
Message-ID: <465963.rc2609895464@nixpkgs.nixlore.dev>
In-Reply-To: <465963.rc2605164670@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.rc2605164670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2609895464
X-GitHub-Login: andre4ik3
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

For simple/normal setups it doesn't impact it at all. 

However now that I think about it, Cockpit allows connecting from one host to another using the "connect to" option, and IIRC it just opens an SSH connection and runs `cockpit-bridge` over it, so if it's not in PATH it will fail? I'll set up a VM to test it. We should probably include this as part of the NixOS tests.

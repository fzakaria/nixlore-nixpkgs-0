From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Thu, 11 Dec 2025 13:57:01 +0000
Message-ID: <465963.rc2610690016@nixpkgs.nixlore.dev>
In-Reply-To: <465963.rc2605164670@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.rc2605164670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2610690016
X-GitHub-Login: lucasew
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

I added cockpit itself to environment.systemPackages when I introduced because otherwise it doesn't detect the core plugin. IIRC this PR changes how this detection works so this line should be unnecessary.

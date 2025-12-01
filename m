From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Mon, 01 Dec 2025 21:47:43 +0000
Message-ID: <465963.rc2578841686@nixpkgs.nixlore.dev>
In-Reply-To: <465963.rc2578770028@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.rc2578770028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2578841686
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -15,6 +15,8 @@ let
>      mkPackageOption
>      ;
>    settingsFormat = pkgs.formats.ini { };
> +  pluginPaths = lib.concatMap (p: p.passthru.cockpitPath) cfg.plugins;
> +  cockpitPkg = cfg.package.override { extraSessionPaths = pluginPaths; };

Thank you for the hint. I did not think about that it would be pretty clean, I think.

However, we still should look at how to manage when plugins need different Python versions or Python with different libs.

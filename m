From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nextcloud35: init at 35.0.0
Date: Mon, 28 Sep 2026 08:48:47 +0000
Message-ID: <565152.rc4120200466@nixpkgs.nixlore.dev>
In-Reply-To: <565152.patch.a805ec0c00ac@nixpkgs.nixlore.dev>
References: <565152@nixpkgs.nixlore.dev> <565152.patch.a805ec0c00ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565152#discussion_r4120200466
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1228,7 +1230,9 @@ in
>            ++ (lib.optional (lib.versionOlder cfg.package.version "30") (upgradeWarning 29 "24.11"))
>            ++ (lib.optional (lib.versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"))
>            ++ (lib.optional (lib.versionOlder cfg.package.version "32") (upgradeWarning 31 "25.11"))
> -          ++ (lib.optional (lib.versionOlder cfg.package.version "33") (upgradeWarning 32 "26.05"));
> +          ++ (lib.optional (lib.versionOlder cfg.package.version "33") (upgradeWarning 32 "26.05"))
> +          ++ (lib.optional (lib.versionOlder cfg.package.version "34") (upgradeWarning 33 "26.05"))
> +          ++ (lib.optional (lib.versionOlder cfg.package.version "35") (upgradeWarning 34 "26.05"));

I don't think this change should have been backported, I am now getting a warning saying version 34 is legacy because it comes "from before NixOS 26.05" (which is not true).

Should we revert this?

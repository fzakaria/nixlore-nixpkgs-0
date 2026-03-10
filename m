From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Tue, 10 Mar 2026 07:31:18 +0000
Message-ID: <496769.rc2909886880@nixpkgs.nixlore.dev>
In-Reply-To: <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r2909886880
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +          WorkingDirectory = serviceDataDir;
> +          StateDirectory = baseNameOf serviceDataDir;
> +          UMask = "0027";
> +        };
> +      };
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";

honest question: how is that writeable to the service?
since it's bind mounted systemd chowns it recursively to the dynamic user at service start? are there any risk that tmpfiles will overwrite owner back when whatever systemd tmpfiles timer fires?

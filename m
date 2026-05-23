From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: relax `checkReversePath` in TUN mode
Date: Sat, 23 May 2026 11:36:03 +0000
Message-ID: <517118.rc3292670691@nixpkgs.nixlore.dev>
In-Reply-To: <517118.patch.16bb18b6660b@nixpkgs.nixlore.dev>
References: <517118@nixpkgs.nixlore.dev> <517118.patch.16bb18b6660b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517118#discussion_r3292670691
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -59,6 +70,8 @@
>          source = "${lib.getExe cfg.package}";
>        };
>  
> +      networking.firewall.checkReversePath = lib.mkIf cfg.tunMode "loose";

User may already have this set to false. Setting loose here would break their config.

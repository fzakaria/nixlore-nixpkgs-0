From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 11:58:44 +0000
Message-ID: <446307.rc2384101193@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384101193
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -629,18 +584,18 @@ in
>            log_media = "stdout";
>          };
>          config_paths = {
> -          config_dir = confDir;
> -          data_dir = stateDir;
> +          config_dir = lib.strings.normalizePath confDir;

Is any `lib.strings.normalizePath` needed?

All of them are constants defined in this file, and seem already normalized (e.g. `lib.strings.normalizePath "/etc/crowdsec/" -> "/etc/crowdsec/"`)

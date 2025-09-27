From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 17:42:38 +0000
Message-ID: <446307.rc2384259219@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2384101193@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2384101193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384259219
X-GitHub-Login: TornaxO7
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

> Is any lib.strings.normalizePath needed?

When I adjusted some paths, there were sometimes issues with paths like `/dir1//dir2` because some paths had a trailing `/` while some not, so I put `lib.strings.normalizePath` where it's needed.
I can change that so that every normal path shouldn't have a trailing `/`.

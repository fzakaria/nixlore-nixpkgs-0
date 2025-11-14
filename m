From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipa: fix proper hostname handling
Date: Fri, 14 Nov 2025 18:09:14 +0000
Message-ID: <461646.rc2528458554@nixpkgs.nixlore.dev>
In-Reply-To: <461646.rc2528453601@nixpkgs.nixlore.dev>
References: <461646@nixpkgs.nixlore.dev> <461646.rc2528453601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461646#discussion_r2528458554
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -279,13 +282,13 @@ in
> [...]
> -          allowed_uids = concatStringsSep ", " cfg.ifpAllowedUids;
> +          allowed_uids = lib.concatStringsSep ", " cfg.ifpAllowedUids;
>          };
>        };
>      };
>  
> -    networking.timeServers = singleton cfg.server;
> +    networking.timeServers = lib.singleton cfg.server;

FreeIPA provides an NTP service, this is useful to keep the time between IPA and the Hosts in sync. There are time-sensitive signatures and so on. But if this is a problem for you this probably should be handled outside this PR as this change does not really change the time-server handling of this module.

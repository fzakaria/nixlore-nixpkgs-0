From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipa: fix proper hostname handling
Date: Fri, 14 Nov 2025 18:07:03 +0000
Message-ID: <461646.rc2528453601@nixpkgs.nixlore.dev>
In-Reply-To: <461646.patch.55429caa64ad@nixpkgs.nixlore.dev>
References: <461646@nixpkgs.nixlore.dev> <461646.patch.55429caa64ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461646#discussion_r2528453601
X-GitHub-Login: patryk4815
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

from beginning setting ntp make no sense to me

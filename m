From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:22:45 +0000
Message-ID: <482922.rc3096940208@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096940208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -253,14 +653,57 @@ in
> [...]
> +      ) "services.komodo-periphery.bindIp is deprecated, use inbound.bindIp instead"
> +      ++ lib.optional (
> +        cfg.allowedIps != [ ]
> +      ) "services.komodo-periphery.allowedIps is deprecated, use inbound.allowedIps instead"
> +      ++ lib.optional (
> +        cfg.serverEnabled != null
> +      ) "services.komodo-periphery.serverEnabled is deprecated, use inbound.serverEnabled instead"
> +      ++ lib.optional (

Plesae use mkRenamedOptionModule for all of these renames.

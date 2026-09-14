From: "DeusProx" <DeusProx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 14 Sep 2026 15:15:16 +0000
Message-ID: <552103.rc4006647605@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4006647605
X-GitHub-Login: DeusProx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,200 @@
> [...]
> +          variant "update" {
> +            object = name;
> +            value = value;
> +          }
> +        ) cfg.singletons
> +        ++ lib.mapAttrsToList (
> +          name: value:
> +          variant (if value.reconcile then "reconcile" else "upsert") {

I'm not completely sure if I understand that code correctly since I'm new to nix stuff, but shouldn't we also check for the possible scope here?

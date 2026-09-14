From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 14 Sep 2026 19:04:04 +0000
Message-ID: <552103.rc4008567973@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4006647605@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4006647605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4008567973
X-GitHub-Login: 0x57e11a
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

... yes we should

ashamed to have made that mistake, huge oversight

thank you lol

From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 23 Nov 2026 18:12:50 +0000
Message-ID: <552103.rc4669997812@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4669997812
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,219 @@
> [...]
> +            scope = value.scope;
> +            value = value.objects;
> +          }
> +        ) cfg.objects;
> +
> +      unsorted = lib.concatMapStringsSep "\n" builtins.toJSON plans;
> +
> +      sorted =

It would be great to allow this derivation to be exposed as a read-only option. I find myself often running a full system rebuild just to test the config. This also would be really helpful for a quick review of settings or a manual apply.

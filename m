From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 14 Aug 2026 18:27:41 +0000
Message-ID: <552103.rc3786252905@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3786252905
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,219 @@
> [...]
> +      example = {
> +        SystemSettings = {
> +          defaultHostname = "mail.example.com";
> +          defaultDomainId = "#mainDomain";
> +        };
> +      };
> +    };
> +    objects = lib.mkOption {

I'm wondering, does it make sense to have `objects` and `singletons` at all, considering how close (but also slightly different) they are to the native format?
It might be better to stick with `extraPlans` (renamed to `operations`) to keep things simple and clear.

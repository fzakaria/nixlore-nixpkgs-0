From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 12 Nov 2026 23:28:32 +0000
Message-ID: <552103.rc4557705723@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4557705723
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,216 @@
> [...]
> +      default = true;
> +      description = "Tell Stalwart to reload its settings when complete";
> +    };
> +    urls = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = "The URLs of the Stalwart instance to provision onto. If multiple URLs are specified, they will be cycled through until one succeeds.";
> +    };
> +    timeout = lib.mkOption {

I can't find a user of `timeout`? I would imagine it would be down in the `ExecStart` block below adding a sleep or something to the systemd unit

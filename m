From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 11 Oct 2026 18:20:58 +0000
Message-ID: <552103.rc4242675037@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4242675037
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,205 @@
> [...]
> +              let
> +                uname = stalwart.admin.username;
> +              in
> +              [
> +                "password:${stalwart.credentials.${uname} or stalwart.admin.username}"
> +              ];
> +
> +            # stalwart does not currently notify systemd that it has started

fyi: upstream merged in support for systemd notify in latest release [1]. 

If the bot doesn’t create a PR to get it updated today, I’ll create one tomorrow.

[1] https://github.com/stalwartlabs/stalwart/releases/tag/v0.16.26

From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 12 Oct 2026 20:49:16 +0000
Message-ID: <552103.rc4252198666@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4242675037@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4242675037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4252198666
X-GitHub-Login: 0x57e11a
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

sounds good! i'd still leave this in, in case someone uses an older version of 0.16

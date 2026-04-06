From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add motd files and directories options
Date: Mon, 06 Apr 2026 03:53:20 +0000
Message-ID: <501536.rc3037842546@nixpkgs.nixlore.dev>
In-Reply-To: <501536.rc3006833592@nixpkgs.nixlore.dev>
References: <501536@nixpkgs.nixlore.dev> <501536.rc3006833592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501536#discussion_r3037842546
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1461,11 +1501,12 @@ let
>                }
>                {
>                  name = "motd";
> -                enable = cfg.showMotd && (config.users.motd != "" || config.users.motdFile != null);
> +                enable = cfg.motd.enable;

The reason I changed it was so that services that add a dropin file to /etc/motd.d (such as Cockpit) can have them be displayed out of the box, which I think is the more expected default behaviour (and then each service has an option to enable/disable its motd dropin as needed). Since the motd is empty by default, it means it's a no-op by default, unless the user sets a motd or enables a service that sets it.

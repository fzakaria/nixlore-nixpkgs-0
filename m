From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 04:22:47 +0000
Message-ID: <539810.rc3548872119@nixpkgs.nixlore.dev>
In-Reply-To: <539810.r4659762450@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.r4659762450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3548872119
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1261,6 +1275,12 @@ let
>                        control = "optional";
>                        modulePath = "${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so";
>                      }
> +                    {
> +                      name = "oo7";
> +                      enable = cfg.oo7.enable;
> +                      control = "optional";
> +                      modulePath = "${pkgs.oo7-pam}/lib/security/pam_oo7.so";

Probably worth using `getLib` here?

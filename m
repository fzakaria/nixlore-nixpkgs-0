From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 00:46:07 +0000
Message-ID: <539810.rc3555699258@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3548872119@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3548872119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3555699258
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

> it will evaluate to the lib output of a package, if it doesn't contain it, it will fallback to the out output.

"the output that contains `/lib`" and "the lib output if it exists otherwise the out output" are effectiely the same, but people don't use `getLib` because of the latter, they use it because of the former

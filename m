From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Tue, 11 Aug 2026 22:00:18 +0000
Message-ID: <537820.rc3762026140@nixpkgs.nixlore.dev>
In-Reply-To: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev> <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#discussion_r3762026140
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
> @@ -0,0 +1,111 @@
> [...]
> +            XORG_SESSIONS_PATH = "${desktops}/share/xsessions";
> +            WAYLAND_SESSIONS_PATH = "${desktops}/share/wayland-sessions";
> +          };
> +        };
> +      };
> +    };
> +
> +    systemd.services.display-manager = {

Some of the `.destkop` files seemingly come with non-absolute exec statements. `ly` solves this by configuring a `$PATH` in its own config, but emptty doesn't seem to have any such option. We'll have to provide the path from outside.

```suggestion
    systemd.services.display-manager = {
      path = [ "/run/current-system/sw" ];
```

From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphical-desktop: remove empty X11 keyboard options
Date: Mon, 13 Jul 2026 03:13:54 +0000
Message-ID: <540827.rc3567840438@nixpkgs.nixlore.dev>
In-Reply-To: <540827.patch.b7ac7ee02aa1@nixpkgs.nixlore.dev>
References: <540827@nixpkgs.nixlore.dev> <540827.patch.b7ac7ee02aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540827#discussion_r3567840438
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
> @@ -93,6 +93,9 @@ let
>  
>          machine.wait_for_x()
>  
> +        with subtest("X11 layout is reported by localectl"):
> +            machine.succeed("localectl status | grep -Fq 'X11 Layout: ${extraConfig.services.xserver.xkb.layout}'")

```suggestion
            status, stdout = machine.execute("localectl")
            t.assertIn("X11 Layout: ${extraConfig.services.xserver.xkb.layout}", stdout)
```

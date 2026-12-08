From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.34 -> 1.5.35
Date: Tue, 08 Dec 2026 22:08:13 +0000
Message-ID: <589998.rc4848457634@nixpkgs.nixlore.dev>
In-Reply-To: <589998.rc4848193784@nixpkgs.nixlore.dev>
References: <589998@nixpkgs.nixlore.dev> <589998.rc4848193784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589998#discussion_r4848457634
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/ibus.nix b/nixos/tests/installed-tests/ibus.nix
> @@ -4,17 +4,26 @@ makeInstalledTest {
> [...]
> +      script = "ibus-daemon --xim --verbose --panel=disable";
>        wantedBy = [ "graphical-session.target" ];
>        partOf = [ "graphical-session.target" ];
>      };
>    };
>  
> +  preTestScript = ''
> +    machine.wait_for_unit("ibus-daemon.service", user="root", timeout=30)

This was useful for debugging, but I think the default is fine. I'll remove the timeout.

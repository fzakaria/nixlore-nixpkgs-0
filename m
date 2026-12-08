From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.34 -> 1.5.35
Date: Tue, 08 Dec 2026 21:45:49 +0000
Message-ID: <589998.rc4848193784@nixpkgs.nixlore.dev>
In-Reply-To: <589998.patch.05e568f713d3@nixpkgs.nixlore.dev>
References: <589998@nixpkgs.nixlore.dev> <589998.patch.05e568f713d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589998#discussion_r4848193784
X-GitHub-Login: stepbrobd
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

would the timeout be too short for the builders? (im not exactly sure as well, what's the reasoning for adding the timeout instead of leaving the default)

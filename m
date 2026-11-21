From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sat, 21 Nov 2026 17:55:26 +0000
Message-ID: <591315.rc4654164185@nixpkgs.nixlore.dev>
In-Reply-To: <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev> <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315#discussion_r4654164185
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -1555,6 +1555,56 @@ let
> [...]
> +        users.users.bob.isNormalUser = true;
> +      };
> +      testScript = ''
> +        start_all()
> +        client.wait_for_unit("dhcpcd.service")
> +        client.wait_until_succeeds("ip addr show dev enp1s0 | grep -q '192.168.1'")
> +
> +        with subtest("readgroup comes before the interface block"):

(opinion, non-blocking) I think we can avoid checking the config file since we have a more comprehensive runtime check below for the actual behavior.

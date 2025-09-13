From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Sat, 13 Sep 2025 23:03:21 +0000
Message-ID: <441410.rc2347002230@nixpkgs.nixlore.dev>
In-Reply-To: <441410.rc2346795650@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev> <441410.rc2346795650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#discussion_r2347002230
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
> @@ -222,4 +272,56 @@ in
> [...]
> +      second = {
> +        ssid = "nixos-test-mixed";
> +        bssid = "02:00:00:00:00:02";
> +        pskRaw = "ext:psk_two";
> +      };
> +    };
> +  };
> +  bssidGuard2 = runBssidTest "bssid-prio-second" "02:00:00:00:00:02" {

It is essentially the same, but it proves that in both direction the guard works and it's not just working by chance because it happens to try one block and not the other.

All in all I'm just trying to add cases so that it wouldn't give false negatives.

> These tests are quite expensive, so I would avoid adding too many if not needed.

That is true. Should I still remove it with my concern with false negatives?

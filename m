From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Sun, 14 Sep 2025 07:47:44 +0000
Message-ID: <441410.rc2347174211@nixpkgs.nixlore.dev>
In-Reply-To: <441410.rc2346795650@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev> <441410.rc2346795650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#discussion_r2347174211
X-GitHub-Login: rnhmjoj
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

Ok, wpa_supplicant uses the first matching network block it founds. So, if you want to make sure the priority override is working, the second test only (bssidGuard2) is enough.

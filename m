From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Sat, 13 Sep 2025 23:00:17 +0000
Message-ID: <441410.rc2347001564@nixpkgs.nixlore.dev>
In-Reply-To: <441410.rc2346794367@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev> <441410.rc2346794367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#discussion_r2347001564
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
> @@ -12,9 +12,33 @@ let
>    };
> 
>    naughtyPassphrase = ''!,./;'[]\-=<>?:"{}|_+@$%^&*()`~ # ceci n'est pas un commentaire'';
> +  naughtyPassphrase' = "correct-horse-battery-staple";

(c.f. test `bssidGuard3`)

Since the documentation on how BSSID field in network blocks really works is a bit hand-wavy, I used this to test my assumptions. With it I can confidently say that "`wpa_supplicant` uses the network block with the right SSID hence the right password to connect".

There are no auth error in the test log at all meaning that `wpa_supplicant` picks the most prioritized network with both SSID and BSSID (if present) matching, skipping auth of the other network block completely.

Should I remove the `bssidGuard3` test?

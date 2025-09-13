From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Sat, 13 Sep 2025 15:46:29 +0000
Message-ID: <441410.rc2346800673@nixpkgs.nixlore.dev>
In-Reply-To: <441410.patch.18a21482c450@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev> <441410.patch.18a21482c450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410#discussion_r2346800673
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
> @@ -12,9 +12,33 @@ let
> [...]
> +      with subtest("Daemon can connect to the access point"):
> +          machine.wait_for_unit("wpa_supplicant-wlan1.service")
> +          machine.wait_until_succeeds(
> +            "wpa_cli -i wlan1 status | grep -q wpa_state=COMPLETED"
> +          )
> +    '';
> +
> +  runConnectionTestWithScript =

This technically doesn't test a connection anymore.
Perhaps, since it's using mac80211_hwsim unlike the basic test, something like `runSimulatorTest`?

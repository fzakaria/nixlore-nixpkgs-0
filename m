From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Tue, 03 Feb 2026 16:15:50 +0000
Message-ID: <484382.rc2759878731@nixpkgs.nixlore.dev>
In-Reply-To: <484382.rc2746156984@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev> <484382.rc2746156984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#discussion_r2759878731
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,7 +123,24 @@ let
>          AmbientCapabilities = [
>            "CAP_NET_ADMIN"
>            "CAP_NET_RAW"
> +        ] ++ lib.optional (!cfg.enableHardening) [
> +          "CAP_SYS_ADMIN"
> +          "CAP_DAC_OVERRIDE"

Now the daemon runs with full previleges again if `enableHardening = false`. I don't think we should try to make it more balanced: the setups that break under `enableHardening` are rare and complicated to reason about.

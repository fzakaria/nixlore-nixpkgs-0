From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Fri, 30 Jan 2026 13:00:00 +0000
Message-ID: <484382.rc2746156984@nixpkgs.nixlore.dev>
In-Reply-To: <484382.patch.4006a9b21c61@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev> <484382.patch.4006a9b21c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#discussion_r2746156984
X-GitHub-Login: SuperSandro2000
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

Can we add a TODO to revisit those in the future?

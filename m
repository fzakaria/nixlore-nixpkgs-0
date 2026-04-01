From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Wed, 01 Apr 2026 06:44:52 +0000
Message-ID: <497895.rc3020130937@nixpkgs.nixlore.dev>
In-Reply-To: <497895.rc2902399935@nixpkgs.nixlore.dev>
References: <497895@nixpkgs.nixlore.dev> <497895.rc2902399935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497895#discussion_r3020130937
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -223,6 +223,20 @@ let
>          doCheck = false;
>        });
>  
> +      # Pinned because systemmonitor in Home Assistant 2026.2.3 still requires
> +      # psutil 7.1.2 and breaks with psutil 7.2.1 (missing sbattery in
> +      # psutil._common).
> +      psutil = super.psutil.overridePythonAttrs (oldAttrs: rec {

Any update on this?

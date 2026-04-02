From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 11:04:33 +0000
Message-ID: <505924.rc3027383761@nixpkgs.nixlore.dev>
In-Reply-To: <505924.patch.8336b2731b0c@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev> <505924.patch.8336b2731b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#discussion_r3027383761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -223,6 +223,10 @@ let
>          doCheck = false;
>        });
>  
> +      # Pinned because systemmonitor in Home Assistant 2026.3.4 still requires
> +      # psutil 7.1.2 and breaks with 7.2.x (missing sbattery in psutil._common).
> +      psutil = self.psutil_7_1;

I tried this exact thing yesterday and some other package broke ..... 

Can you build the systemmonitor home assistant test to verify?

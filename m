From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psutil_7_1: init at 7.1.2, home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Thu, 02 Apr 2026 17:54:22 +0000
Message-ID: <505924.rc3029489583@nixpkgs.nixlore.dev>
In-Reply-To: <505924.rc3027383761@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev> <505924.rc3027383761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924#discussion_r3029489583
X-GitHub-Login: matteo-pacini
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

https://github.com/user-attachments/assets/244b595b-2e3f-40f4-851a-4c29ac382e44

Builds fine - had to cherry pick the commits on a temp branch cut from `master`, to avoid rebuilding the world

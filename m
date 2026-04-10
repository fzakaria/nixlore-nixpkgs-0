From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: disable LoginTo by default
Date: Fri, 10 Apr 2026 22:14:18 +0000
Message-ID: <508083.rc3066967075@nixpkgs.nixlore.dev>
In-Reply-To: <508083.rc3065334111@nixpkgs.nixlore.dev>
References: <508083@nixpkgs.nixlore.dev> <508083.rc3065334111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508083#discussion_r3066967075
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -151,7 +162,7 @@ in
>      };
>  
>      # Enable connecting to remote hosts from the login page
> -    systemd.services = mkIf (cfg.settings ? LoginTo -> cfg.settings.LoginTo) {
> +    systemd.services = mkIf (cfg.settings.WebService.LoginTo or true) {

The built-in default in cockpit is true, we set it to default false lower down. The warning is also printed either if it's true *or not set* to also represent this default. So unset = enabled. But I agree let's not give it the ssh program unless it's explicitly enabled.

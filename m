From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: disable LoginTo by default
Date: Fri, 10 Apr 2026 15:52:05 +0000
Message-ID: <508083.rc3065334111@nixpkgs.nixlore.dev>
In-Reply-To: <508083.patch.560d08f1001f@nixpkgs.nixlore.dev>
References: <508083@nixpkgs.nixlore.dev> <508083.patch.560d08f1001f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508083#discussion_r3065334111
X-GitHub-Login: LeSuisse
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

Should we use `or false` to fallback to the sane option by default?

From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 11:43:54 +0000
Message-ID: <426875.rc2245149547@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2243995476@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2243995476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2245149547
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,945 @@
> [...]
> +
> +      systemd.packages = [ cfg.package ];
> +
> +      systemd.timers.crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
> +        description = "Update the crowdsec hub index";
> +        wantedBy = [ "timers.target" ];
> +        timerConfig = {
> +          OnCalendar = "daily";

I believe that is what I suggested.

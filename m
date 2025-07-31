From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 09:37:51 +0000
Message-ID: <426875.rc2244873796@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2243995476@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2243995476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2244873796
X-GitHub-Login: 0x4A6F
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

It is implemented in systemd with [RandomizedDelaySec](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html#RandomizedDelaySec=).

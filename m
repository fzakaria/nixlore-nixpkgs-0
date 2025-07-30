From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Wed, 30 Jul 2025 22:41:08 +0000
Message-ID: <426875.rc2243995476@nixpkgs.nixlore.dev>
In-Reply-To: <426875.r3073530952@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.r3073530952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2243995476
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

```suggestion
          OnCalendar = "daily";
          RandomizedDelaySec = 300;
```

Since this will be hitting CrowdSec Hub daily, we should splay this like the [official cron script][1] to avoid causing load spikes for the server.

[1]: https://github.com/crowdsecurity/crowdsec/blob/76ea87c6bae9cdcbaec6fdb5f56962f64affb701/config/crowdsec.cron.daily

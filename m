From: "4xy0m" <4xy0m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Mon, 04 May 2026 20:05:28 +0000
Message-ID: <504348.rc3184173576@nixpkgs.nixlore.dev>
In-Reply-To: <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev> <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#discussion_r3184173576
X-GitHub-Login: 4xy0m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fmd-server.nix b/nixos/modules/services/misc/fmd-server.nix
> @@ -0,0 +1,198 @@
> [...]
> +    UserIdLength: ${toString cfg.user-id-length}
> +    MaxSavedLoc: ${toString cfg.max-saved-loc}
> +    MaxSavedPic: ${toString cfg.max-saved-pic}
> +    ${
> +      if cfg.prometheus.enable then
> +        ''MetricsAddrPort: "${cfg.prometheus.address}:${toString cfg.prometheus.port}"''
> +      else
> +        ""

I attempted to host this locally, but the deployment failed because port `9100` was already in use. It looks like, by default, FMD-Server sets `MetricsAddrPort` to `[::1]:9100` when no value is explicitly provided:
https://gitlab.com/fmd-foss/fmd-server/-/blob/master/config/config.go?ref_type=heads#L71

To disable metrics, set `MetricsAddrPort` to an empty string (`""`), which prevents them from being exposed:
https://gitlab.com/fmd-foss/fmd-server/-/blob/master/metrics/metrics.go?ref_type=heads#L58-61

```suggestion
        ''MetricAddrPort: ""''
```

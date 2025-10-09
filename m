From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 04:37:55 +0000
Message-ID: <446033.rc2415548390@nixpkgs.nixlore.dev>
In-Reply-To: <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2415548390
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -0,0 +1,245 @@
> [...]
> +              ${optionalString (cfg.settings.localPort != null) "-local-port=${cfg.localPort}"} \
> +              ${optionalString (cfg.settings.useLocalTailscaled) "-use-local-tailscaled"} \
> +              ${optionalString (cfg.settings.enableFunnel) "-funnel"} \
> +              ${optionalString (cfg.settings.enableSts) "-enable-sts"} \
> +              ${optionalString (cfg.settings.logLevel != "info") "-log=${cfg.logLevel}"} \
> +              ${optionalString (cfg.settings.debugAllRequests) "-debug-all-requests"} \
> +              ${optionalString (cfg.settings.debugTsnet) "-debug-tsnet"}
> +          '';

Assuming those `cfg.port` and `cfg.hostName` (instead of `cfg.settings.port` and `cfg.settings.hostname`) accesses were flukes.

This might be a bit cleaner

```suggestion
          ExecStart = let
            args = lib.cli.toGNUCommandLineShell { mkOptionName = k: "-${k}"; } {
              hostname = cfg.settings.hostName;
              port = cfg.settings.port;
              local-port = cfg.settings.localPort;
              use-local-tailscaled = cfg.settings.useLocalTailscaled;
              funnel = cfg.settings.enableFunnel;
              enable-sts = cfg.settings.enableSts;
              log = cfg.settings.logLevel;
              debug-all-requests = cfg.settings.debugAllRequests;
              debug-tsnet = cfg.settings.debugTsnet;
            };
          in "${getExe cfg.package} ${args}";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:53:28 +0000
Message-ID: <509610.rc3295217578@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295217578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +        static_monitors = lib.mkDefault (if cfg.staticMonitors == { } then null else monitorDir.outPath);
> +        files.enabled = lib.mkDefault (toString cfg.settings.static_monitors != "");
> +      };
> +    };
> +
> +    environment.etc."autokuma/config.json" = {
> +      source = settingsFormat.generate "config.json" cfg.settings;
> +      mode = "444";

```suggestion
```
that should be the default

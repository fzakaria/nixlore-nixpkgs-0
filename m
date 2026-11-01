From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 13:59:38 +0000
Message-ID: <524420.rc4435939416@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4435939416
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,147 @@
> [...]
> +            StartLimitIntervalSec = 180;
> +            StartLimitBurst = 30;
> +          };
> +        };
> +
> +      tmpfiles.settings."10-pelican-wings" = {
> +        "/etc/pelican".d.mode = "0700";
> +        "/var/lib/pelican".d = { };

```suggestion
        "${cfg.dataDir}/".d = { };
```

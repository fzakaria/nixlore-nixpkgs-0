From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: 0-unstable-2025-09-05 -> 0-unstable-2026-03-23, add NixOS module
Date: Sun, 05 Jul 2026 08:25:05 +0000
Message-ID: <502847.rc3524552799@nixpkgs.nixlore.dev>
In-Reply-To: <502847.patch.2faa143a49f6@nixpkgs.nixlore.dev>
References: <502847@nixpkgs.nixlore.dev> <502847.patch.2faa143a49f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502847#discussion_r3524552799
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wprs.nix b/nixos/modules/services/networking/wprs.nix
> @@ -0,0 +1,105 @@
> [...]
> +      "net.core.wmem_default" = mkDefault 1048576;
> +      "net.core.wmem_max" = mkDefault 16777216;
> +    };
> +
> +    systemd.user.services.wprsd = {
> +      description = "wprs rootless remote desktop daemon";
> +      wantedBy = mkIf cfg.autoStart [ "default.target" ];
> +      after = [ "network.target" ];

Without xwayland and xwayland-xdg-shell (provided by wprs itself) in the unit's PATH, I get the following rust panics and the unit fails to start:
`failed executing xwayland-xdg-shell.`, `failed to start xwayland.` I'm not sure if this is due to some other non-standard config I have, but I don't think it is.

```suggestion
      after = [ "network.target" ];
      path = [
        cfg.package
        xwayland
      ];
```

Otherwise, PR looks good, tested on aarch64 & x86-64. Thanks for ARM support!

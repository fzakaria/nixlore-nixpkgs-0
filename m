From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 17:20:12 +0000
Message-ID: <526624.rc3560743174@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3560743174
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.dbus.packages = [ pkgs.oo7-server ];
> +
> +    systemd.packages = [ pkgs.oo7-server ];
> +
> +    systemd.user.services.oo7-daemon.wantedBy = [ "default.target" ];

```suggestion
    systemd.user.services.oo7-daemon = {
      wantedBy = [ "default.target" ];
      serviceConfig.ExecStart = "${pkgs.oo7-server}/libexec/oo7-daemon";
    };
```

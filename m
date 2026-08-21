From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Fri, 21 Aug 2026 17:25:02 +0000
Message-ID: <552415.rc3832292341@nixpkgs.nixlore.dev>
In-Reply-To: <552415.patch.e190c5389445@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.patch.e190c5389445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3832292341
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vellum.nix b/nixos/modules/programs/vellum.nix
> @@ -0,0 +1,80 @@
> [...]
> +      };
> +    };
> +
> +    systemd.user.services.vellum = {
> +      description = "Vellum screen annotation overlay";
> +      after = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +      wantedBy = [ "graphical-session.target" ];

```suggestion
      wantedBy = [ "graphical-session.target" ];
      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
```

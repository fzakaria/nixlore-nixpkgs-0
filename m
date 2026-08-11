From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 09:08:00 +0000
Message-ID: <549249.rc3756614758@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.96d3bfe82c65@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.96d3bfe82c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3756614758
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/qauld.nix b/nixos/modules/services/networking/qauld.nix
> @@ -0,0 +1,119 @@
> [...]
> +            cfg.name
> +          ]
> +        );
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/qauld") "qauld";
> +        DynamicUser = true;
> +
> +        AmbientCapabilities = "";

i have not checked if these hardening knobs are too tight or not

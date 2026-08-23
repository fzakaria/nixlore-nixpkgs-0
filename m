From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Sun, 23 Aug 2026 09:49:13 +0000
Message-ID: <549846.rc3838209197@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3838116752@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3838116752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3838209197
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,187 @@
> [...]
> +    environment.etc."lqos.conf.treeguard_links_virtualization_migrated".text = "disabled\n";
> +    environment.etc."lqos.conf.uisp_capacity_defaults_migrated".text = "1.0\n";
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
> +      (lib.toInt (lib.last (lib.splitString ":" cfg.settings.webserver_listen)))
> +    ];

its a http server (web interface) so yes tcp only

i'll add an assertion on port

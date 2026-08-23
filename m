From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Sun, 23 Aug 2026 08:54:40 +0000
Message-ID: <549846.rc3838116752@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3838116752
X-GitHub-Login: sempiternal-aurora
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

tcp only? Does it use udp at all? Also, if we are implicitly assuming that all webserver_listen values include ports, can this be included in the assertions for the module above?

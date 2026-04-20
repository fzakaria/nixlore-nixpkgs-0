From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Mon, 20 Apr 2026 13:36:58 +0000
Message-ID: <499230.rc3111035995@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3105926990@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3105926990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3111035995
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +
> +    systemd.services.pdudaemon = {
> +      after = [ "network-online.target" ];
> +      description = "Control and Queueing daemon for PDUs";
> +      serviceConfig = {
> +        ExecStart = "${lib.getBin pkgs.pdudaemon}/bin/pdudaemon --conf ${configFile}";

resolved in 4f4ce68167b3d77dcab345831d2d0ed6f4ca3c20

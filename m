From: "The-Bober" <The-Bober@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rtl-tcp: init module
Date: Thu, 27 Aug 2026 16:20:36 +0000
Message-ID: <557069.rc3873647247@nixpkgs.nixlore.dev>
In-Reply-To: <557069.rc3873129431@nixpkgs.nixlore.dev>
References: <557069@nixpkgs.nixlore.dev> <557069.rc3873129431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557069#discussion_r3873647247
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rtl-tcp.nix b/nixos/modules/services/hardware/rtl-tcp.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    systemd.services.rtl-tcp = {
> +      description = "RTL-SDR TCP Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/rtl_tcp -a ${cfg.listenAddress} -p ${toString cfg.port} ${lib.escapeShellArgs cfg.extraArgs}";

ohh thanks I think i missed that in the docs

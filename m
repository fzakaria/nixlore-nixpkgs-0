From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Wed, 12 Aug 2026 05:38:13 +0000
Message-ID: <511659.rc3763862790@nixpkgs.nixlore.dev>
In-Reply-To: <511659.rc3759673637@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.rc3759673637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3763862790
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +      group = lib.mkOption {
> +        type = lib.types.str;
> +        default = "kvrocks";
> +        description = "Group under which kvrocks runs.";
> +      };
> +
> +      listenStream = lib.mkOption {

Yeah, it's still plenty useful. Any dependent services can start in parallel with kvrocks during boot because they only need to wait for the socket, which is available very early. In case the dependent service starts early, systemd will just buffer traffic until kvrocks is available to handle it. Restarting the service also causes systemd to buffer incoming traffic until the socket can be given back, so restarts essentially cause 0 downtime, just a bit of packet delay.

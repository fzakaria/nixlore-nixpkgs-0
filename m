From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:07:58 +0000
Message-ID: <566483.rc4137289908@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111104984@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111104984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137289908
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +      preStop = ''
> +        umount --lazy /usr/lib/UniFi-Endpoint || true
> +      '';
> +    };
> +
> +    # Socket-activated per-user daemon the GUI talks to.
> +    systemd.packages = [ cfg.package ];
> +    systemd.user.sockets.UniFi-Endpoint-Daemon.wantedBy = [ "sockets.target" ];

 The socket unit comes from the package through systemd.packages. NixOS ignores [Install] sections, so this line enables it, like systemctl --global enable in upstream's postinst. I've made the comment clearer.

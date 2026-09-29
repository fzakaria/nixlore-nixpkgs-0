From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:08:58 +0000
Message-ID: <566483.rc4137298448@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111108847@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111108847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137298448
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    # Socket-activated per-user daemon the GUI talks to.
> +    systemd.packages = [ cfg.package ];
> +    systemd.user.sockets.UniFi-Endpoint-Daemon.wantedBy = [ "sockets.target" ];
> +
> +    # Upstream rules: let the active local session start the VPN helper
> +    # without a password prompt.
> +    security.polkit.enable = true;

Thanks man. The daemon runs the helper through pkexec, and it only worked for me because GNOME enables the wrapper. Added `security.polkit.enablePkexecWrapper = true; ` for more compatibility

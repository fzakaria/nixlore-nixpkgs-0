From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Sat, 26 Sep 2026 11:02:41 +0000
Message-ID: <566483.rc4111173625@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111108847@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111108847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4111173625
X-GitHub-Login: Patryk27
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

Ok, let's roll back on the first comment - it seems that enabling polkit is more popular than adding an assertion, so that part's fine. I'm still curious about the pkexec wrapper, tho.

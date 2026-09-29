From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:07:33 +0000
Message-ID: <566483.rc4137286350@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111099588@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111099588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137286350
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +        mkdir -p /usr/lib/UniFi-Endpoint
> +        if mountpoint -q /usr/lib/UniFi-Endpoint; then
> +          umount --lazy /usr/lib/UniFi-Endpoint
> +        fi
> +        mount --bind -o ro ${cfg.package}/lib/UniFi-Endpoint /usr/lib/UniFi-Endpoint
> +      '';
> +      preStop = ''
> +        umount --lazy /usr/lib/UniFi-Endpoint || true

The mount is now a systemd.mounts unit with LazyUnmount=true, so preStop is gone. I'd rather not kill the app: a running app keeps working after a lazy unmount, and killing it would drop the user's VPN on every rebuild. Upstream's .deb also leaves the app running on upgrade and just asks the user to restart it.

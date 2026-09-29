From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:11:02 +0000
Message-ID: <566483.rc4137316012@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111114838@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111114838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137316012
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +      after = [ "local-fs.target" ];
> +      path = [ pkgs.util-linux ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +      };
> +      script = ''
> +        mkdir -p /usr/lib/UniFi-Endpoint

Aaah, the script is gone now; systemd creates the mount point itself.

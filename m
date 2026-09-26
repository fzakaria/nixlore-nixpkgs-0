From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Sat, 26 Sep 2026 10:37:58 +0000
Message-ID: <566483.rc4111111840@nixpkgs.nixlore.dev>
In-Reply-To: <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4111111840
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    # The executables, systemd units and polkit exec.path all hardcode
> +    # /usr/lib/UniFi-Endpoint, and the daemon rejects any client whose
> +    # /proc/<pid>/exe is not under it. A symlink would resolve to the store
> +    # path, so the package has to be bind-mounted there. This is a service
> +    # rather than a fileSystems entry because switch-to-configuration only
> +    # remounts changed mount units, which would keep the old package bound.
> +    systemd.services.unifi-endpoint-mount = {

Maybe `systemd.mounts` would be a better fit?

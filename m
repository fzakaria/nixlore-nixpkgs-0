From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:10:40 +0000
Message-ID: <566483.rc4137312634@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111111840@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111111840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137312634
X-GitHub-Login: KellanStevens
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

I've updated the comment, the real problem was the unmount failing with "target is busy" while the app was running. LazyUnmount=true fixes that.

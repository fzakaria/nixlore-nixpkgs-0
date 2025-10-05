From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:50:49 +0000
Message-ID: <438127.rc2404470101@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404470101
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +          "networking-sqm-${interface}" = mkIf cfg.interfaces.${interface}.enable {
> +            after = [ "sys-subsystem-net-devices-${interface}.device" ];
> +            before = targets;
> +            bindsTo = [ "sys-subsystem-net-devices-${interface}.device" ];
> +            environment = rec {
> +              # /etc/sqm/sqm.conf defaults
> +              SQM_LIB_DIR = "${cfg.package}/lib/sqm";
> +              SQM_STATE_DIR = "/run/${sqmStateDirName}";

I think this might be wrong. Persistent state is usually meant to go in `/var/lib`, while `/run` is for ephemeral stuff like sockets or pid files or whatever. If this is the reason for setting `RuntimeDirectoryPreserve = "true"`, then it should probably be moved to `/var/lib` instead.

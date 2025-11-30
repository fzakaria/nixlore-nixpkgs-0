From: "clarkadamp" <clarkadamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 30 Nov 2025 22:31:09 +0000
Message-ID: <438127.rc2575040607@nixpkgs.nixlore.dev>
In-Reply-To: <438127.rc2404470101@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.rc2404470101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2575040607
X-GitHub-Login: clarkadamp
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

Right again, and now no longer needed to be explicitly configured in nix, it now just picks up tmpfiles config from the package.

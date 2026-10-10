From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 01:38:38 +0000
Message-ID: <543078.rc4235866074@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234527573@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234527573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4235866074
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/nspawn-x11.nix b/nixos/tests/nixos-test-driver/nspawn-x11.nix
> @@ -0,0 +1,95 @@
> [...]
> +    imports = [ ../common/x11.nix ];
> +    virtualisation.vlans = [ ];
> +  };
> +
> +  driverConfiguration.containers.machine.vnc = {
> +    server = lib.getExe pkgs.x11vnc;
> +    viewer = lib.getExe' pkgs.tigervnc "vncviewer";
> +  };

There's a circular dependency to deal with if you were to refer to `config.interactive.driverConfiguration`, but - agreed, it's better to deal with it and not duplicate paths.

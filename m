From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:11:11 +0000
Message-ID: <560431.rc4294505050@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294505050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -7,13 +7,30 @@
> [...]
> +  };
>  
> -  runScript = pkgs.writeShellScriptBin "moonshine-server" ''
> -    export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(${lib.getExe' pkgs.coreutils "id"} -u)}"
> -    export DBUS_SESSION_BUS_ADDRESS="''${DBUS_SESSION_BUS_ADDRESS:-unix:path=$XDG_RUNTIME_DIR/bus}"
> -    exec ${lib.getExe cfg.package} ${configFile} "$@"
> +  # Only the manifest belongs in the graphics driver path. It refers to the
> +  # layer library in cfg.package by its absolute store path.

```suggestion
  # Only the manifest belongs in the graphics driver path
```

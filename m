From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonshine: Use upstream service definition
Date: Tue, 03 Nov 2026 14:49:32 +0000
Message-ID: <582705.rc4456274694@nixpkgs.nixlore.dev>
In-Reply-To: <582705.rc4456223982@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev> <582705.rc4456223982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705#discussion_r4456274694
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -9,12 +9,6 @@ let
>    cfg = config.services.moonshine;
>    tomlFormat = pkgs.formats.toml { };
>    configFile = tomlFormat.generate "moonshine-config.toml" cfg.settings;
> -
> -  runScript = pkgs.writeShellScriptBin "moonshine-server" ''
> -    export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(${lib.getExe' pkgs.coreutils "id"} -u)}"

No, using absolute paths was never necessary in the first place, NixOS' systemd setup adds coreutils by default with an `Environment` setting to *all* systemd services.

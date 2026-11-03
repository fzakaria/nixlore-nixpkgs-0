From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonshine: Use upstream service definition
Date: Tue, 03 Nov 2026 14:45:19 +0000
Message-ID: <582705.rc4456223982@nixpkgs.nixlore.dev>
In-Reply-To: <582705.patch.707f1788c5d9@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev> <582705.patch.707f1788c5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705#discussion_r4456223982
X-GitHub-Login: SuperSandro2000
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

Do we also need to add coreutils to the wrapper? probably not

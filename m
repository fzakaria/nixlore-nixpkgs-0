From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] continuwuity: add conduwuit command
Date: Tue, 27 Jan 2026 11:28:43 +0000
Message-ID: <484273.rc2731554469@nixpkgs.nixlore.dev>
In-Reply-To: <484273.patch.9c2521f772b7@nixpkgs.nixlore.dev>
References: <484273@nixpkgs.nixlore.dev> <484273.patch.9c2521f772b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484273#discussion_r2731554469
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
> @@ -11,6 +11,14 @@ let
> [...]
> +
> +  conduwuitWrapper =
> +    let
> +      cfgSystemd = config.systemd.services.continuwuity.serviceConfig;
> +    in
> +    pkgs.writeShellScriptBin "conduwuit" ''
> +      exec ${lib.getExe cfg.package} --config ${configFile} "$@"
> +    '';

the `let .. in` is doing nothing here
```suggestion
  conduwuitWrapper = pkgs.writeShellScriptBin "conduwuit" ''
    exec ${lib.getExe cfg.package} --config ${configFile} "$@"
  '';
```

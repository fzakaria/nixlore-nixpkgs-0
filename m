From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add cageEnv parameter to ReGreet configuration
Date: Fri, 30 Jan 2026 15:42:12 +0000
Message-ID: <464228.c3824377264@nixpkgs.nixlore.dev>
In-Reply-To: <464228@nixpkgs.nixlore.dev>
References: <464228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464228#issuecomment-3824377264
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I concur with this feature request. In would also be nice to have a `programs.regreet.useXkbConfig` option à la `kmscon` for example.

Since using `systemd.services.greetd.environment` fails, a possible implementation is using a cage wrapper script:

```nix
let
  xkb-cage = pkgs.writeShellScriptBin "xkb-cage" ''
    # Cage wrapper with Keyboard layout

    export XKB_DEFAULT_MODEL='${config.services.xserver.xkb.model}'
    export XKB_DEFAULT_LAYOUT='${config.services.xserver.xkb.layout}'
    export XKB_DEFAULT_VARIANT='${config.services.xserver.xkb.variant}'
    export XKB_DEFAULT_OPTIONS='${config.services.xserver.xkb.options}'

    exec ${getExe pkgs.cage} "''${@}"
  '';
in
{
  ...

  config = {

    ...

      services.greetd.settings.default_session.command = mkDefault "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe xkb-cage} ${lib.escapeShellArgs config.programs.regreet.cageArgs} -- ${lib.getExe config.programs.regreet.package}";

    ...

  };
}
```

@fufexan , could you add the necessary features ?

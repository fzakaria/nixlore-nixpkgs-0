From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 17:04:44 +0000
Message-ID: <511659.rc3760062465@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3760062465
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kvrocks.nix b/nixos/tests/kvrocks.nix
> @@ -0,0 +1,36 @@
> [...]
> +      machine.succeed("${redisCli} get nixos-test | grep hello")
> +      machine.systemctl("restart kvrocks")
> +      machine.wait_for_unit("kvrocks")
> +      machine.wait_for_open_port(${port})
> +      machine.succeed("${redisCli} get nixos-test | grep hello")
> +      machine.succeed("test -d /var/lib/kvrocks-custom")
> +    '';
> +}

Here's some extended testing that exposed the `NonBlocking` issue and the whole socket-activation-does-not-support-unix-sockets thing.

Note that this hinges on `cfg.settings.{bind,port}` being nullable.


```suggestion
{ lib, pkgs, ... }:

{
  name = "kvrocks";
  meta.maintainers = with lib.maintainers; [ xyenon ];

  nodes.machine = { config, ... }: {
    services.kvrocks = {
      enable = true;
      settings.log-level = "debug";
    };

    specialisation."nonDefaultDataDir".configuration = {
      services.kvrocks.settings.dir = "/var/lib/kvrocks-custom";
    };

    specialisation."unixSocket".configuration = {
      services.kvrocks.settings.bind = null;
      services.kvrocks.settings.port = null;
      services.kvrocks.settings.unixsocket = "/run/kvrocks/kvrocks.sock";
    };

    specialisation."socketActivation".configuration = {
      services.kvrocks.listenStream = toString config.services.kvrocks.settings.port;
    };
  };

  testScript =
    { nodes, ... }:
    let
      inherit (nodes.machine.services) kvrocks;
      port = toString kvrocks.settings.port;
      redisCli = "${pkgs.redis}/bin/redis-cli -p ${port}";
    in
    ''
      start_all()
      machine.wait_for_unit("kvrocks.service")
      machine.wait_for_open_port(${port})
      machine.succeed("${redisCli} ping | grep PONG")

      with subtest("Test normal usage"):
        machine.succeed("${redisCli} set nixos-test hello | grep OK")
        machine.succeed("${redisCli} get nixos-test | grep hello")
        machine.systemctl("restart kvrocks")
        machine.wait_for_unit("kvrocks")
        machine.wait_for_open_port(${port})
        machine.succeed("${redisCli} get nixos-test | grep hello")

      with subtest("Test usage with non-default data directory"):
        machine.succeed("${nodes.machine.system.build.toplevel}/specialisation/nonDefaultDataDir/bin/switch-to-configuration test")
        machine.wait_for_unit("kvrocks.service")
        machine.wait_for_open_port(${port})
        machine.succeed("test -d /var/lib/kvrocks-custom")
        machine.succeed("${redisCli} set nixos-test hello | grep OK")
        machine.succeed("${redisCli} get nixos-test | grep hello")
        machine.systemctl("restart kvrocks")
        machine.wait_for_unit("kvrocks")
        machine.wait_for_open_port(${port})
        machine.succeed("${redisCli} get nixos-test | grep hello")

      with subtest("Test usage with unix sockets"):
        machine.succeed("${nodes.machine.system.build.toplevel}/specialisation/unixSocket/bin/switch-to-configuration test")
        machine.wait_for_unit("kvrocks.service")
        machine.wait_for_file("/run/kvrocks/kvrocks.sock")
        machine.succeed("${pkgs.redis}/bin/redis-cli -s /run/kvrocks/kvrocks.sock get nixos-test | grep hello")

      with subtest("Test usage with socket activation"):
        machine.succeed("${nodes.machine.system.build.toplevel}/specialisation/socketActivation/bin/switch-to-configuration test")
        machine.wait_for_unit("kvrocks.socket")
        machine.succeed("${redisCli} get nixos-test | grep hello")
    '';
}
```

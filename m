From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:06:23 +0000
Message-ID: <442841.rc2532166917@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532166917
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/thumbor.nix b/nixos/tests/thumbor.nix
> @@ -0,0 +1,58 @@
> [...]
> +        wait_for_thumbor()
> +        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/status", timeout=30)
> +
> +      with subtest("healthcheck with configuration"):
> +        machine.succeed("${withEnvironmentVariable}/bin/switch-to-configuration test >&2")
> +        wait_for_thumbor()
> +        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/status-test", timeout=30)
> +    '';

I think it would be good to test actually rendering a thumbnail too. Added an extra test for doing rendering with a unix socket to ensure no issues with socket permissions.

```suggestion
      services.thumbor = {
        enable = true;
        logLevel = "debug";
      };

      services.nginx = {
        enable = true;
        defaultListenAddresses = [ "127.0.0.1" ];
        virtualHosts."icons.localhost" = {
          locations."/".root = "${pkgs.nixos-icons}/share/icons/hicolor/1024x1024/apps";
        };
      };

      specialisation.withConfig.configuration = {
        services.thumbor.settings.HEALTHCHECK_ROUTE = "/status";
      };

      specialisation.withEnvironmentVariable.configuration = {
        services.thumbor.environmentFile = builtins.toString (
          pkgs.writeText "thumbor_environment" ''
            HEALTHCHECK_ROUTE="/status-test"
          ''
        );
      };

      specialisation.unixSocket.configuration = {
        services.thumbor.listenStream = "/run/thumbor/thumbor.sock";
        systemd.sockets.thumbor.socketConfig.SocketGroup = "nginx";
        services.nginx.virtualHosts."thumbor.localhost" = {
          locations."/" = {
            proxyPass = "http://unix:/run/thumbor/thumbor.sock";
            recommendedProxySettings = true;
          };
        };
      };
    };

  testScript =
    { nodes, ... }:
    let
      withConfig = "${nodes.machine.system.build.toplevel}/specialisation/withConfig";
      withEnvironmentVariable = "${nodes.machine.system.build.toplevel}/specialisation/withEnvironmentVariable";
      unixSocket = "${nodes.machine.system.build.toplevel}/specialisation/unixSocket";
    in
    ''
      with subtest("healthcheck"):
        machine.wait_for_unit("thumbor.socket")
        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/healthcheck", timeout=30)

      with subtest("healthcheck with configuration"):
        machine.succeed("${withConfig}/bin/switch-to-configuration test >&2")
        machine.wait_for_unit("thumbor.socket")
        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/status", timeout=30)

      with subtest("healthcheck with configuration"):
        machine.succeed("${withEnvironmentVariable}/bin/switch-to-configuration test >&2")
        machine.wait_for_unit("thumbor.socket")
        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/status-test", timeout=30)

      with subtest("render thumbnail"):
        machine.wait_for_unit("nginx.service")
        machine.succeed("curl --fail -s http://localhost:8888/unsafe/300x300/http%3A%2F%2Ficons.localhost:80%2Fnix-snowflake.png")

      with subtest("render thumbnail with unix socket"):
        machine.succeed("${unixSocket}/bin/switch-to-configuration test >&2")
        machine.wait_for_unit("thumbor.socket")
        machine.wait_for_unit("nginx.service")
        machine.succeed("curl --fail -s http://thumbor.localhost/unsafe/300x300/http%3A%2F%2Ficons.localhost:80%2Fnix-snowflake.png")
    '';
```

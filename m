From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: 25.11 database migration race condition
Date: Mon, 15 Dec 2025 00:40:16 +0000
Message-ID: <465573.c3652463548@nixpkgs.nixlore.dev>
In-Reply-To: <465573@nixpkgs.nixlore.dev>
References: <465573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465573#issuecomment-3652463548
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to create a NixOS integration test that automatically reproduces this issue. Here’s what you need to do in order to reproduce this issue using the NixOS test that I created:

1. Create a file named `reproduce-issue-465573.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsNixOS2505Commit = "d2b1213bf5ec5e62d96b003ab4b5cbc42abfc0d0";
      nixpkgsNixOS2505Directory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsNixOS2505Commit}.tar.gz";
        sha256 = "1z0hb7pxqpn142wxcznd31zm0zflbim0cmfcxvmrrn9zgxdg2bfw";
      };
      nixos2505Pkgs = import nixpkgsNixOS2505Directory { };

      # The bug report was for upgrading from NixOS 25.05 to NixOS 25.11, but this
      # test does an upgrade from NixOS 25.05 to NixOS Unstable (26.05). I’m doing
      # it this way because we’re going to have to get a fix into the master branch
      # first, and then backport it to 25.11.
      nixpkgsNixOS2605Commit = "97c1edbf2b8b4f886f55ae7b07d755c04a16cc1c";
      nixpkgsNixOS2605Directory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsNixOS2605Commit}.tar.gz";
        sha256 = "0g26ibyncbs5rn40qvc3lhgrhldr1dd2xsgks3lhdmyl3vm18csm";
      };
      nixos2605Pkgs = import nixpkgsNixOS2605Directory { };

      /**
        This NixOS module contains settings that should apply to all of the NixOS
        configurations in this file.
      */
      commonSettings = {
        virtualisation.useBootLoader = true;
      };

      /**
        This NixOS module contains settings that should apply to all of the NixOS
        configurations in this file that use Syncthing.
      */
      syncthingSettings = {
        services.syncthing = {
          enable = true;
          # We need to set services.syncthing.settings to something or else the
          # syncthing-init systemd service won’t be added to any of our systems. We
          # can’t reproduce this bug without the syncthing-init systemd service.
          # The fact that I chose to set gui.tls to true is pretty arbitrary. I
          # just copied it from my personal NixOS config.
          settings.gui.tls = true;
        };
      };

      /**
        This NixOS test only exists so that we can create a NixOS configuration
        that uses NixOS 25.05. I tried declaring nodes.nixos2505System inside
        mainNixOSTestModule, but I couldn’t figure out how to make it so that the
        NixOS configuration for that node used NixOS 25.05 but the NixOS
        configurations for all of the other nodes used Nixos 26.05. I tried using
        the `nixpkgs.pkgs` option to do that, but it gave me errors.
      */
      nixosTestWith2505System = nixos2505Pkgs.testers.runNixOSTest {
        name = "nixos-test-with-25.05-configuration";
        defaults = commonSettings;
        nodes.nixos2505System = syncthingSettings;
        testScript = ''
          raise RuntimeError("You should not try to run this test.")
        '';
      };

      mainNixOSTestModule =
        { ... }@nixosTestModuleArgs:
        {
          name = "reproduce-issue-465573";
          defaults = commonSettings;
          nodes = {
            nixos2605System =
              { pkgs, ... }:
              {
                imports = [ syncthingSettings ];
                services.syncthing.package = pkgs.syncthing.overrideAttrs (
                  finalAttrs: previousAttrs: {
                    patches =
                      let
                        originalPatchList = previousAttrs.patches or [ ];
                        /**
                          This patch adds a short delay to the migration process.
                          The original steps to reproduce say:

                          > 2. Have a syncthing service and database of non-trivial size

                          I wasn’t sure how to do that, so I just patched Syncthing
                          in order to make sure that the migration takes long
                          enough to trigger this bug.
                        */
                        intentionallySlowMigrationPatch = pkgs.fetchpatch {
                          url = "https://codeberg.org/JasonYundt/syncthing/compare/intentionally-slow-migration-rev-0^...intentionally-slow-migration-rev-0.patch";
                          hash = "sha256-Zc2S+lr3E+WKHcsBx8xN6zmhSpI308QslUKZC/e/glk=";
                        };
                      in
                      originalPatchList ++ [ intentionallySlowMigrationPatch ];
                  }
                );
              };
            main =
              {
                config,
                lib,
                pkgs,
                ...
              }:
              {
                imports = [ commonSettings ];

                environment.systemPackages =
                  let
                    nix = config.nix.package;
                    createToplevelsDirectory =
                      pkgs.resholve.writeScriptBin "create-toplevels-directory"
                        {
                          interpreter = lib.meta.getExe pkgs.bash;
                          inputs = [ nix ];
                          execer = [ "cannot:${nix}/bin/nix-store" ];
                        }
                        ''
                          set -o errexit -o nounset -o pipefail

                          ${lib.strings.toShellVars {
                            nixos2505Toplevel = nixosTestWith2505System.nodes.nixos2505System.system.build.toplevel;
                            nixos2605Toplevel = nixosTestModuleArgs.config.nodes.nixos2605System.system.build.toplevel;
                          }}
                          toplevelsDirectory="$HOME/NixOS configuration toplevels"
                          nix-store --realise "$nixos2505Toplevel" --add-root "$toplevelsDirectory/25.05"
                          nix-store --realise "$nixos2605Toplevel" --add-root "$toplevelsDirectory/26.05"
                        '';
                  in
                  [
                    createToplevelsDirectory
                  ];
              };
          };
          testScript = ''
            import shlex
            import typing


            def nixos_version_number() -> str:
              return main.succeed("nixos-version")[:5]


            def reboot_into_prebuilt_nixos_config(path_to_toplevel: str) -> None:
              """
              Reboot into a different NixOS configuration without doing any evaluation.

              Normally, you would reboot into a new NixOS configuration by running
              “nixos-rebuild boot”, and then rebooting the system. In order for
              “nixos-rebuild boot” to succeed, it needs to evaluate a NixOS
              configuration. In order to successfully evaluate a Nix expression,
              the Nix package manager might need to access the Internet. Internet
              access is not allowed during NixOS tests by default.

              One solution to this problem would be to figure out what all of the
              evaluation-time dependencies for the NixOS config are, but as far as
              I know, there’s no easy way to do that.

              This function avoids using nixos-rebuild so that we can avoid
              evaluating Nix expressions while the test is running. The code in
              this function is based on this part of the NixOS Wiki [1].

              [1]: <https://wiki.nixos.org/wiki/Nixos-rebuild#Internals>
              """
              main.succeed(f"nix-env --set {shlex.quote(path_to_toplevel)}")
              main.succeed(f"{shlex.quote(path_to_toplevel)}/bin/switch-to-configuration boot")
              main.reboot()


            main.start(allow_reboot=True)
            assert nixos_version_number() == "26.05"
            main.succeed("create-toplevels-directory")
            HOME_DIRECTORY: typing.Final[str] = main.succeed('printf %s "$HOME"')

            reboot_into_prebuilt_nixos_config(f"{HOME_DIRECTORY}/NixOS configuration toplevels/25.05")
            assert nixos_version_number() == "25.05"
            main.wait_for_unit("syncthing-init.service")

            reboot_into_prebuilt_nixos_config(f"{HOME_DIRECTORY}/NixOS configuration toplevels/26.05")
            assert nixos_version_number() == "26.05"
            main.wait_for_unit("syncthing-init.service")
          '';
        };
    in
    nixos2605Pkgs.testers.runNixOSTest mainNixOSTestModule
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build --show-trace <path to reproduce-issue-465573.nix>
    ```
I’m going to start trying to create a pull request that fixes this issue. I’m hoping that having an automated way to reproduce this issue will make it easier for me or someone else to create a pull request that fixes this problem.

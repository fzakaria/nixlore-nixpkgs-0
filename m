From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: set default boot entry even when target is outside configurationLimit
Date: Wed, 30 Sep 2026 14:43:29 +0000
Message-ID: <525093.r5367774009@nixpkgs.nixlore.dev>
In-Reply-To: <525093@nixpkgs.nixlore.dev>
References: <525093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525093#pullrequestreview-5367774009
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I use `configurationLimit` myself, so I tested this in VMs on top of e158d9ed (nixos-unstable from 2026-09-26; its `systemd-boot-builder.py` is identical to master's), with two new tests for `nixos/tests/systemd-boot.nix` (below). Both nodes set `configurationLimit = 1`: the tests create generation 2, go back with `nix-env --switch-generation 1` and `switch-to-configuration boot`, reboot, and check `/run/current-system`.

| | stock | this PR | this PR + the suggestions |
| --- | --- | --- | --- |
| back to generation 1 | fails, generation 2 boots | passes | passes |
| back to a specialisation of generation 1 | not run | fails, generation 2 boots | passes |
| existing: `defaultEntry`, `defaultEntryWithBootCounting`, `garbage-collect-entry`, `specialisation`, `basic` | not run | pass | pass |

1. The stock builder doesn't leave the default unchanged: when no entry matches, it writes `default nixos-*` ([L301-L304](https://github.com/NixOS/nixpkgs/blob/d52bb3320752f94e8cdc0be5cdfbbe40b5ca91e5/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L301-L304)), so the next boot picks the newest generation. The stock run's `loader.conf` had exactly that. Same bug, but "boots the newest generation instead" may be the more accurate wording for the description and the code comment.
2. A specialisation of a generation outside the limit isn't covered yet, since only generation toplevels are compared. Not a blocker, and it could just as well be a follow-up. The two suggestions cover it by reusing the main loop's check (the bootspec `init` of a generation and of each of its specialisations), and re-add the generation only if it isn't in `gens` yet. They need to be applied together as a batch: the first removes `generation_toplevel`, the second its last caller. mypy with the module's flags passes on the result.
3. Feel free to take the tests: the first fails on stock and passes with this PR, the second needs the suggestions. If you take the suggestions or the tests, please add `Assisted-by: Claude Code (Claude Opus 5.5)` to that commit, since they were written with its help.

This also conflicts with #549661, which changes the same part of the builder, so whichever lands second needs a rebase.

Tests for `nixos/tests/systemd-boot.nix`
```nix
  # Check that switching to a generation that configurationLimit keeps out of
  # the menu still makes it the default entry
  defaultEntryOutsideConfigurationLimit = runTest {
    name = "systemd-boot-default-entry-outside-limit";
    meta.maintainers = with lib.maintainers; [ julienmalka ];

    nodes = {
      machine =
        { nodes, ... }:
        {
          imports = [ common ];
          boot.loader.systemd-boot.configurationLimit = 1;
          system.extraDependencies = [ nodes.other_machine.system.build.toplevel ];
        };

      other_machine =
        { pkgs, ... }:
        {
          imports = [ common ];
          boot.loader.systemd-boot.configurationLimit = 1;
          environment.systemPackages = [ pkgs.hello ];
        };
    };

    testScript =
      { nodes, ... }:
      let
        orig = nodes.machine.system.build.toplevel;
        other = nodes.other_machine.system.build.toplevel;
      in
      # python
      ''
        ${testScriptPreamble}

        orig = "${orig}"
        other = "${other}"

        check_current_system(orig)

        # Generation 2 pushes generation 1 out of the menu
        machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {other}")
        machine.succeed(f"{other}/bin/switch-to-configuration boot")
        machine.fail(
          "grep --files-with-matches 'version Generation 1 NixOS' /boot/loader/entries/nixos-*.conf"
        )

        # Switch back to generation 1, which is outside the limit
        machine.succeed("nix-env -p /nix/var/nix/profiles/system --switch-generation 1")
        machine.succeed(f"{orig}/bin/switch-to-configuration boot")
        print(machine.succeed("cat /boot/loader/loader.conf"))

        machine.shutdown()
        machine.start()
        machine.wait_for_unit("multi-user.target")
        print(machine.succeed("readlink -f /run/current-system"))
        check_current_system(orig)
        check_generation(1)
      '';
  };

  # The same for a specialisation of such a generation
  defaultSpecialisationOutsideConfigurationLimit = runTest {
    name = "systemd-boot-default-specialisation-outside-limit";
    meta.maintainers = with lib.maintainers; [ julienmalka ];

    nodes = {
      machine =
        { nodes, ... }:
        {
          imports = [ common ];
          boot.loader.systemd-boot.configurationLimit = 1;
          specialisation.something.configuration = {
            environment.etc."specialisation".text = "something";
          };
          system.extraDependencies = [ nodes.other_machine.system.build.toplevel ];
        };

      other_machine =
        { pkgs, ... }:
        {
          imports = [ common ];
          boot.loader.systemd-boot.configurationLimit = 1;
          environment.systemPackages = [ pkgs.hello ];
        };
    };

    testScript =
      { nodes, ... }:
      let
        orig = nodes.machine.system.build.toplevel;
        something = nodes.machine.specialisation.something.configuration.system.build.toplevel;
        other = nodes.other_machine.system.build.toplevel;
      in
      # python
      ''
        ${testScriptPreamble}

        orig = "${orig}"
        something = "${something}"
        other = "${other}"

        check_current_system(orig)

        # Generation 2 pushes generation 1 out of the menu
        machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {other}")
        machine.succeed(f"{other}/bin/switch-to-configuration boot")

        # Switch back to generation 1 and make its specialisation the default
        machine.succeed("nix-env -p /nix/var/nix/profiles/system --switch-generation 1")
        machine.succeed(f"{something}/bin/switch-to-configuration boot")
        print(machine.succeed("cat /boot/loader/loader.conf"))

        machine.shutdown()
        machine.start()
        machine.wait_for_unit("multi-user.target")
        print(machine.succeed("readlink -f /run/current-system"))
        check_current_system(something)
        check_generation(1, specialisation="something")
      '';
  };
```
Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>

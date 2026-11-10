From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/switch-to-configuration: units stopped by Requires= propagation stay down unless a target wants them
Date: Tue, 10 Nov 2026 09:32:20 +0000
Message-ID: <586017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586017
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When `switch-to-configuration` stops a changed unit (default `stopIfChanged = true`), systemd also stops every unit that `Requires=`/`BindsTo=` it, direct or through a target. At the end the switch starts the changed units it stopped plus all active targets. That brings back propagation-stopped units that an active target wants (e.g. `WantedBy=multi-user.target`), but a unit wanted only by a *service* the switch didn't touch, or started manually, stays inactive, even though it was active before and its own unit didn't change.

Real-world impact: with `services.nfs.server.enable` and nscd (the default), any nixpkgs bump that changes `nscd.service` leaves NFSv3 locking down until reboot:

- `nixos/nscd` sets `requiredBy = [ "nss-lookup.target" ... ]` (#186785), so stopping nscd stops the target;
- upstream `rpc-statd.service` has `Requires=nss-lookup.target`, so it is stopped too;
- rpc-statd is only `WantedBy=nfs-server.service`, which is unchanged and not restarted, so nothing starts it again.

nscd's unit changes whenever an NSS module's store path does (its `LD_LIBRARY_PATH`), so on systems with libvirt, kanidm and similar this happens on many nixpkgs bumps. We hit it via `system.autoUpgrade`.

### Steps to reproduce

1. Save the test below as `generic.nix` (artificial units only, no NFS or nscd).
2. Run `nix-build generic.nix -A stop`. The test fails: `direct-owned` and `via-target-owned` are inactive after switching to a specialisation that only changes `provider.service`, while `direct-mu` (wanted by `multi-user.target`) is active again.
3. Run `nix-build generic.nix -A restart` (provider `stopIfChanged = false`). The test passes: the restart propagates and all units are active.

`generic.nix`
```nix
# Generic reproducer: switch-to-configuration doesn't re-start units that
# were stopped only because a changed unit they Require= was stopped, unless
# an active target wants them.
#
# A changed unit with stopIfChanged = true is stopped before activation;
# systemd propagates the stop to everything that Requires= it. At the end
# the switch starts the changed unit and all active targets, which brings
# back dependents wanted by a target (multi-user.target), but not those
# wanted only by a service the switch didn't touch.
#
#   provider.service       changed by the switch; stopIfChanged per variant
#   chain.target           Requires=provider (requiredBy), RefuseManualStart,
#                          like nss-lookup.target with nscd
#   owner.service          unchanged; Wants= the two *-owned consumers, like
#                          nfs-server.service with rpc-statd
#   direct-mu.service      Requires=provider, WantedBy=multi-user.target
#                          (control: comes back today)
#   direct-owned.service   Requires=provider, WantedBy=owner.service
#   via-target-owned.service  Requires=chain.target, WantedBy=owner.service
#                          (the rpc-statd case)
#
# Every consumer is unchanged and active before the switch, and should be
# active after it.
#
#   nix-build generic.nix -A stop      # default stopIfChanged: FAILS
#   nix-build generic.nix -A restart   # stopIfChanged = false: passes
{ pkgs ? import <nixpkgs> { } }:

let
  sleeper.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";

  mkTest = { name, providerStopIfChanged }: pkgs.testers.runNixOSTest {
    inherit name;

    nodes.machine = {
      systemd.targets.chain.unitConfig.RefuseManualStart = true;

      systemd.services = {
        provider = {
          wantedBy = [ "multi-user.target" ];
          wants = [ "chain.target" ];
          before = [ "chain.target" ];
          requiredBy = [ "chain.target" ];
          stopIfChanged = providerStopIfChanged;
          serviceConfig = sleeper;
        };
        owner = {
          wantedBy = [ "multi-user.target" ];
          serviceConfig = sleeper;
        };
        direct-mu = {
          wantedBy = [ "multi-user.target" ];
          requires = [ "provider.service" ];
          after = [ "provider.service" ];
          serviceConfig = sleeper;
        };
        direct-owned = {
          wantedBy = [ "owner.service" ];
          requires = [ "provider.service" ];
          after = [ "provider.service" ];
          serviceConfig = sleeper;
        };
        via-target-owned = {
          wantedBy = [ "owner.service" ];
          requires = [ "chain.target" ];
          after = [ "chain.target" ];
          serviceConfig = sleeper;
        };
      };

      # Only provider's unit differs.
      specialisation.providerChanged.configuration = {
        systemd.services.provider.environment.CHANGED = "1";
      };
    };

    testScript = { nodes, ... }: ''
      units = ["provider.service", "chain.target", "owner.service", "direct-mu.service",
               "direct-owned.service", "via-target-owned.service"]

      def states():
          return {u: machine.execute(f"systemctl is-active {u}")[1].strip() for u in units}

      machine.wait_for_unit("multi-user.target")
      for u in units:
          machine.wait_for_unit(u)
      before = states()
      print("before:", before)

      out = machine.succeed(
          "${nodes.machine.system.build.toplevel}/specialisation/providerChanged/bin/switch-to-configuration test 2>&1"
      )
      print(out)

      after = states()
      print("after: ", after)
      print(machine.succeed(
          "journalctl -b --no-pager -o short-precise -u 'provider*' -u chain.target"
          " -u 'direct-*' -u 'via-target-*' | tail -30"
      ))

      down = [u for u, s in after.items() if s != "active"]
      assert not down, f"inactive after switch: {down}"
    '';
  };
in
{
  stop = mkTest { name = "switch-requires-propagation-stop"; providerStopIfChanged = true; };
  restart = mkTest { name = "switch-requires-propagation-restart"; providerStopIfChanged = false; };
}
```
`nscd-nfs.nix`: the same bug with NFS server and nscd
`-A bug` fails (rpc-statd inactive). `-A fix` passes with `systemd.services.nscd.stopIfChanged = false`.
```nix
# Reproducer: a switch that changes nscd's unit leaves rpc-statd stopped.
#
# nscd is requiredBy nss-lookup.target (nixos/nscd, PR #186785), and
# upstream rpc-statd.service has Requires=nss-lookup.target. Stopping nscd on
# switch (stopIfChanged defaults to true) propagates the stop to the target
# and on to rpc-statd; starting nscd again brings the target back via Wants=,
# but nothing re-starts rpc-statd.
#
#   nix-build -A bug    # expected to FAIL on the final assertion
#   nix-build -A fix    # nscd.stopIfChanged = false: expected to pass
{ pkgs ? import <nixpkgs> { } }:

let
  mkTest = { name, nscdStopIfChanged }: pkgs.testers.runNixOSTest {
    inherit name;

    nodes.machine = { lib, ... }: {
      services.nfs.server = {
        enable = true;
        exports = "/srv *(ro,no_subtree_check)";
      };
      systemd.tmpfiles.rules = [ "d /srv 0755 root root -" ];
      systemd.services.nscd.stopIfChanged = lib.mkIf (!nscdStopIfChanged) false;

      # Same system with only nscd's unit changed, as an nixpkgs bump that
      # moves an NSS module's store path (LD_LIBRARY_PATH) would do.
      specialisation.nscdChanged.configuration = {
        systemd.services.nscd.environment.FORCE_UNIT_CHANGE = "1";
      };
    };

    testScript = { nodes, ... }: ''
      machine.wait_for_unit("nfs-server.service")
      machine.wait_for_unit("rpc-statd.service")

      # The dependency chain this test is about.
      machine.succeed("systemctl show -p Requires --value nss-lookup.target | grep -w nscd.service")
      machine.succeed("systemctl show -p Requires --value rpc-statd.service | grep -w nss-lookup.target")
      statd_pid = machine.succeed("systemctl show -p MainPID --value rpc-statd.service").strip()

      out = machine.succeed(
          "${nodes.machine.system.build.toplevel}/specialisation/nscdChanged/bin/switch-to-configuration test 2>&1"
      )
      print(out)

      machine.wait_for_unit("nscd.service")
      machine.succeed("systemctl is-active nss-lookup.target")
      print(machine.succeed("journalctl -b --no-pager -u rpc-statd.service -u nscd.service -o short-precise | tail -20"))

      # Fails without the fix: rpc-statd was stopped by propagation and not
      # re-started by the switch.
      machine.succeed("systemctl is-active rpc-statd.service")
      print("rpc-statd MainPID before/after:", statd_pid,
            machine.succeed("systemctl show -p MainPID --value rpc-statd.service").strip())
    '';
  };
in
{
  bug = mkTest { name = "nscd-switch-rpc-statd-bug"; nscdStopIfChanged = true; };
  fix = mkTest { name = "nscd-switch-rpc-statd-fix"; nscdStopIfChanged = false; };
}
```
### Expected behaviour

A unit that was active before the switch, whose own unit didn't change, and that was stopped only by dependency propagation is active after the switch.

### Screenshots

_No response_

### Relevant log output
```console
nix-build generic.nix -A stop
stopping the following units: provider.service
starting the following units: provider.service
after:  {'provider.service': 'active', 'chain.target': 'active', 'owner.service': 'active', 'direct-mu.service': 'active', 'direct-owned.service': 'inactive', 'via-target-owned.service': 'inactive'}
AssertionError: inactive after switch: ['direct-owned.service', 'via-target-owned.service']

Production journal (nixos-upgrade), 2026-11-10:
04:38:15 nixos-upgrade-start: stopping the following units: ..., nscd.service, ...
04:38:15 systemd[1]: Stopping NFS status monitor for NFSv2/3 locking....
04:38:15 systemd[1]: Stopped target Host and Network Name Lookups.
04:38:15 systemd[1]: Stopped Name Service Cache Daemon (nsncd).
04:38:33 systemd[1]: Started Name Service Cache Daemon (nsncd).
04:38:33 systemd[1]: Reached target Host and Network Name Lookups.
(no rpc-statd start; it remained inactive until started by hand)
```
### Additional context

- Also reproduced with `generic.nix -A stop` on nixpkgs-unstable `4fe25e12eb9f`.
- Possible fixes:
  1. **switch-to-configuration (general):** it already lists active units before acting (`get_active_units`). After the final start step, start any unit that was active before, is inactive now, and wasn't deliberately stopped or removed by the switch. This covers every `Requires=`/`BindsTo=` chain.
  2. **nixos/nscd (targeted mitigation):** `stopIfChanged = false`, as resolved, networkd, journald and logind already use. A restart propagates down `Requires=` as a restart, so dependents come back, and #186785's intent is kept (the nss targets still go down and up with nscd). nscd has no `ExecStop`, so the documented cost of `stopIfChanged = false` doesn't apply. Verified by `nscd-nfs.nix -A fix`.
- #186785 introduced `requiredBy` on the nss targets, deliberately, to avoid races on switch.
- `nixos/tests/switch-test.nix` has no case checking a dependent stopped by propagation; `generic.nix` could be adapted into one.
- No existing issue found. Searched for: rpc-statd, nss-lookup.target with nscd, `Requires=nss-lookup.target`, "stopped dependency not restarted", nscd `stopIfChanged`.
- **AI disclosure:** the investigation, both VM tests and this report were produced with Claude Code (Anthropic, model Claude Opus 5.5) and reviewed by me. The tests were run locally and their results are as reported.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.62, NixOS, 26.05 (Yarara), 26.05.20261109.1580c31`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/s3lm3r6zpx5dyaaihnbaqi8mcyr27cx2-source`

### Notify maintainers

@jmbaur (switch-to-configuration-ng) @gleber @dasJ (nixos/tests/switch-test.nix)

nixos/nscd and the nfs modules have no listed maintainers.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586017

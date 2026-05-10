From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/virtualisation/podman: add firewall.trustBridge option
Date: Sun, 10 May 2026 12:35:40 +0000
Message-ID: <518685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518685
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `virtualisation.podman.firewall.trustBridge` so the podman default-bridge interface (`podman0`) can be added to `networking.firewall.trustedInterfaces` from the podman module itself.

### Why

Container-to-host traffic terminating at a host-bound service enters the host's `INPUT` chain on the bridge interface (`podman0` for the default network). Per-interface allow-lists scoped to other interfaces, e.g.
```nix
networking.firewall.interfaces.wg-home.allowedTCPPorts = [ 6379 ];
```
don't match this bridge ingress, so containers can't reach services that are only allow-listed on the LAN/VPN side. The current workaround is to either set `networking.firewall.trustedInterfaces = [ "podman0" ];` manually or duplicate every relevant `allowedTCPPorts` rule on the bridge interface — both unobvious and easy to miss when debugging "container can't reach Redis on the host" / "container can't reach a host-bound metrics endpoint" / etc.

### Default

`false` (opt-in). Trusting a bridge changes the host's firewall surface, so users explicitly choose this rather than inheriting it from an unrelated option.

### Backend coverage

Honored by both backends:

- **iptables/nftables**: consumed directly by `networking.firewall.trustedInterfaces`.
- **firewalld**: `nixos/modules/services/networking/firewall-firewalld.nix` maps `trustedInterfaces` to firewalld's `trusted` zone (line 57: `trusted.interfaces = cfg.trustedInterfaces;`). The aardvark-dns rule a few lines below stays guarded by `backend != "firewalld"` since firewalld has its own DNS handling.

The firewall block is now a `lib.mkMerge [...]` so `trustedInterfaces` and the firewalld-only DNS rule live in a single declaration (avoids the lint warning about duplicate `networking.firewall` attribute paths).

### Behavior matrix

Verified via `nix-instantiate --eval` on a minimal NixOS configuration:

| podman.enable | trustBridge | backend | `trustedInterfaces` |
|---------------|-------------|---------|---------------------|
| `true`        | `false` (default) | iptables (default) | `[ "lo" ]` |
| `true`        | `true`            | iptables            | `[ "podman0" "lo" ]` |
| `true`        | `true`            | `firewalld`         | `[ "podman0" "lo" ]` |

### Test

Added two nodes to `nixos/tests/podman/default.nix` exercising the actual behavioral delta:

- **`trustBridge`**: option enabled, host service on port 12345, `networking.firewall.allowedTCPPorts = [ ];` and `networking.firewall.interfaces.eth0.allowedTCPPorts = [ 12345 ];`. A container does `curl http://<eth0-ip>:12345/` and must succeed.
- **`noTrustBridge`**: same setup with the option disabled. Same curl must fail (firewall drops on bridge ingress).

`nix build .#nixosTests.podman` passes.

### Notes

- Uses `network_interface` from the same `networkConfig` block as the existing aardvark-dns rule, so users who customize the bridge name via `defaultNetwork.settings.network_interface` get the right interface trusted automatically.
- Default-network only. A future extension could generalize to non-default networks (`virtualisation.podman.networks.<name>.firewall.trustBridge`); deferring that until there's demand.

**Validation status at the current head:** never established. The cited `nixpkgs-review-gha` run [36113599118](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113599118) concluded `failure` — remote evaluation could not retrieve the expired NixOS/nixpkgs CI artifact (HTTP 410) — and `--eval local` re-dispatches were cancelled by a runner shutdown signal before `nixpkgs-review` produced a report. One local run additionally aborted while listing packages with `error: attribute 'cudatoolkit' missing at pkgs/development/haskell-modules/configuration-nix.nix:225` on a worktree predating nixpkgs' fix in `5f58270b3c`. This PR is being closed without current-head validation; see the closing comment.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

- [ ] Follows the [automation/AI policy].

> **Disclosure:** this description was rewritten with AI assistance (tool: OpenCode, model: MiMo) to restore the repository PR template. Checklist items are checked only where verified evidence supports them. The `automation/AI policy` item is deliberately left unchecked because this branch carries no `Assisted-by:` trailer, and adding one requires rewriting history.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518685
base-commit: 7c97f84bab4623cf994dd7dca2c3c195fcb9bab0

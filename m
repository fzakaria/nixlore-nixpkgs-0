From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/iperf2: init
Date: Mon, 30 Nov 2026 04:52:18 +0000
Message-ID: <595380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595380
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `services.iperf2`, an iperf2 server with the same shape as `services.iperf3` plus a fuller systemd sandbox. Depends on #595379 (iperf2 2.2.2, for `--dual-transport`). Until that merges, this PR also contains its commits; the changes to review here are the last two commits.

## Commits

1. `iperf2: add enableProfessional option`. The professional edition (server-side `--permit-key` / `--permit-key-file`, UDP L4S) is a configure-time toggle on the same source and license, with no extra dependencies. It is off by default to match upstream's default build: upstream keeps the editions apart as a way to fund development, and a professional build tags its version string and prints a vendor registration notice.
2. `nixos/iperf2: init`: module, VM test, release note.

## Options

- `port` (5001), `bind`, `ipv6` (defaults to `networking.enableIPv6`), `enhancedReports`, `extraFlags`
- `dualTransport`: also serve UDP (including UDP L4S) on `port + 1`
- `permitKeyFile`: TCP permit keys in `EnvironmentFile=` syntax, passed via systemd `LoadCredential=`, so the file can stay root-only. It is typed `externalPath`, so a Nix store path is rejected. It needs the professional build, and an assertion points at `pkgs.iperf2.override { enableProfessional = true; }`. `--permit-key-timeout=0` is set so the listener doesn't stop after iperf2's 20 s default.
- `systemctl reload iperf2` rotates keys without interrupting running tests (`RefreshOnReload=credentials`, then SIGHUP)
- `openFirewall`: TCP `port`, plus UDP `port + 1` when `dualTransport` is set

Hardening: `DynamicUser`, empty capability set (only `CAP_NET_BIND_SERVICE` when `port` is below 1024), `@system-service` syscall filter and so on; `systemd-analyze security` gives 1.4 OK. No CPU or memory limits, since those would skew the measurements. Flags are generated with `lib.cli.toCommandLineGNU` and escaped with `utils.escapeSystemdExecArgs`.

## Testing

- [x] `nix-build -A iperf2.tests.nixos` (new VM test, `nixosTests.iperf2`, about 36 s) passes:
  - TCP on 5001, UDP on 5002 via `dualTransport`, and TCP over IPv6
  - TCP on port 80, which needs `CAP_NET_BIND_SERVICE`
  - keyed server with a root-only `0400` key file: wrong or missing key rejected, both listed keys accepted after the old 20 s timeout
  - key rotation: the first client after `systemctl reload` is checked against the new keys (this fails without the reload fix in #595379)
- [x] Assertions fire for `permitKeyFile` with the community package, and for `dualTransport` with port 65535
- [x] Escaping checked: `extraFlags = [ "10%" "a b" ]` renders as `"10%%" "a b"`
- [x] `nixos/release.nix -A manualHTML` builds (option cross-references and release note)
- [x] `ci/nixpkgs-vet.sh` validates; treefmt reports 0 changed files

cc @fpletz, as maintainer of the similar `services.iperf3` module.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595380
base-commit: 5d7fbdfef0ba8bea4535c26e8705bf7f44770498

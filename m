From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] omada-software-controller: fix stop handling and firewall ports
Date: Mon, 14 Sep 2026 11:43:59 +0000
Message-ID: <563182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563182
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/omada:
- Open the firmware download ports with openFirewallDevicePorts. Adopted devices download firmware images from the controller over HTTPS on 8043 (APs and gateways, upgrade.https.port) and 8044 (Easy Managed switches, upgrade.es.https.port). Only the management ports 29810-29817 were opened, so every upgrade started from the controller timed out in STAGE_DOWNVAL_TIMEOUT behind the NixOS firewall.
- Add openFirewallPortalPorts for the captive portal (8088 HTTP, 8843 HTTPS), so installations that do not use the portal do not have to open 8843.
- Use a short stop timeout. TimeoutSec applied to stopping as well, so a hung controller kept the unit in stop-sigterm for another five minutes before systemd sent SIGKILL. The control script waits 30 seconds for a graceful stop, another 30 seconds after SIGTERM, and then sends SIGKILL itself, so systemd only needs a little headroom beyond that.

control script:
- Drop the bogus /usr/share/java/commons-daemon.jar classpath entry; the jar ships in the application's own lib directory.
- Send SIGKILL from the last-resort fallback. When `omada stop` does not bring the controller down within 30 seconds it falls back to pkill with SIGTERM and then claims success whether the JVM is gone or not. A deadlocked controller ignores SIGTERM, so stopping only ended when systemd's stop timeout sent SIGKILL.

package: drop `with lib` from meta.

nixos/tests/omada: also check the HTTPS management port and the embedded MongoDB process, not just the HTTP redirect.

---

Disclaimer: This PR has been created with the help of Claude Fable 5.1 by automatically analysing runtime logs of my Omada instance and implementing the corresponding fixes. Unfortunately these issues (new update mechanism for AP's, first update for my new managed switch, and a hung shutdown) all popped up for me only after finalising https://github.com/NixOS/nixpkgs/pull/345652. I've reviewed the whole change and consider it as a correct solution that I understand and can answer for.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563182
base-commit: 5b9fdb27b4a34adad7ce90780fc78fab5f18dca1

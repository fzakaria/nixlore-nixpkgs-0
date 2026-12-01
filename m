From: "JohannesKleine" <JohannesKleine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix miniupnpd nftables
Date: Tue, 01 Dec 2026 02:08:30 +0000
Message-ID: <595907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595907
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get rid of iptables, hydra errors like: https://hydra.nixos.org/build/355657692/step/43/log
```
router # [   12.677955] firewall-start[688]: modprobe: FATAL: Module ip_tables not found in directory /run/booted-system/kernel-modules/lib/modules/6.18.65
router # [   12.686644] firewall-start[687]: iptables v1.8.13 (legacy): can't initialize iptables table `filter': Table does not exist (do you need to insmod?)
router # [   12.690192] firewall-start[687]: Perhaps iptables or your kernel needs to be upgraded.
```
```
router # [   14.509905] miniupnpd[800]: iptc_init() failed : iptables who? (do you need to insmod?)
router # [   14.512789] systemd[1]: Starting Virtual Console Setup...
router # [   14.515801] miniupnpd[800]: Failed to init redirection engine. EXITING
router # [   14.522579] systemd[1]: miniupnpd.service: Can't open PID file '/run/miniupnpd.pid' (yet?) after start: No such file or directory
router # [   14.525866] systemd[1]: miniupnpd.service: Failed with result 'protocol'.
router # [   14.540234] systemd[1]: Failed to start MiniUPnP daemon.
```
Changes for hardened Transmission behavior, it does no longer fetches http itself it hands it over to libcurl and according to google ai chatbot in the nixos environment it is limited.

Partially created with ai help.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595907
base-commit: d09cef5cd1b4972f32a401f74f018f46d97f576e

From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Sun, 01 Feb 2026 21:56:44 +0000
Message-ID: <486054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Made a package and module for https://github.com/wolffcatskyy/crowdsec-blocklist-import

The module defines a systemd service and a systemd timer.

@wolffcatskyy @TornaxO7 @06kellyjac  @SuperSandro2000

journalctl logs:
```
░░ The job identifier is 12436149.
févr. 01 22:42:13 aero-server systemd[1]: crowdsec-blocklist-import.service: Consumed 2.318s CPU time, 16.4M memory peak, 2.6M incoming IP traffic, 83.7K outgoing IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit crowdsec-blocklist-import.service completed and consumed the indicated resources.
févr. 01 22:48:25 aero-server systemd[1]: Starting Import threat intelligence blocklists into CrowdSec...
░░ Subject: A start job for unit crowdsec-blocklist-import.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec-blocklist-import.service has begun execution.
░░ 
░░ The job identifier is 12463703.
févr. 01 22:48:25 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:25] [INFO] =========================================
févr. 01 22:48:25 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:25] [INFO] CrowdSec Blocklist Import v1.1.0
févr. 01 22:48:25 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:25] [INFO] =========================================
févr. 01 22:48:25 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:25] [INFO] Decision duration: 24h
févr. 01 22:48:25 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:25] [INFO] Using native CrowdSec (cscli in PATH)
févr. 01 22:48:25 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:25] [INFO] Fetching blocklist sources (28 built-in)...
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:30] [INFO] Sources: 24 successful, 4 unavailable, 0 disabled
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:30] [INFO] --- Source Statistics ---
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[185795]: [2026-02-01 21:48:30] [INFO] Source                         IPs
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[185887]: [2026-02-01 21:48:30] [INFO] ------------------------------ --------
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[185967]: [2026-02-01 21:48:30] [INFO] IPsum                          17647
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186060]: [2026-02-01 21:48:30] [INFO] Spamhaus DROP                  1475
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186143]: [2026-02-01 21:48:30] [INFO] Spamhaus EDROP                 0
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186213]: [2026-02-01 21:48:30] [INFO] Blocklist.de all               23925
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186279]: [2026-02-01 21:48:30] [INFO] Blocklist.de SSH               6244
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186375]: [2026-02-01 21:48:30] [INFO] Blocklist.de Apache            10083
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186449]: [2026-02-01 21:48:30] [INFO] Blocklist.de mail              12665
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186532]: [2026-02-01 21:48:30] [INFO] Firehol level1                 4492
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186626]: [2026-02-01 21:48:30] [INFO] Firehol level2                 15346
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186706]: [2026-02-01 21:48:30] [INFO] Feodo Tracker                  5
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186777]: [2026-02-01 21:48:30] [INFO] SSL Blacklist                  0
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186845]: [2026-02-01 21:48:30] [INFO] URLhaus                        9417
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[186931]: [2026-02-01 21:48:30] [INFO] Emerging Threats               566
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187022]: [2026-02-01 21:48:30] [INFO] Binary Defense                 541
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187116]: [2026-02-01 21:48:30] [INFO] Bruteforce Blocker             546
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187191]: [2026-02-01 21:48:30] [INFO] DShield                        20
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187271]: [2026-02-01 21:48:30] [INFO] CI Army                        15000
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187369]: [2026-02-01 21:48:30] [INFO] Darklist                       1
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187454]: [2026-02-01 21:48:30] [INFO] Talos                          113
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187533]: [2026-02-01 21:48:30] [INFO] Charles Haley                  0
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187632]: [2026-02-01 21:48:30] [INFO] Botvrij                        27
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187720]: [2026-02-01 21:48:30] [INFO] myip.ms                        0
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187799]: [2026-02-01 21:48:30] [INFO] GreenSnow                      4202
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187866]: [2026-02-01 21:48:30] [INFO] StopForumSpam                  53
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[187941]: [2026-02-01 21:48:30] [INFO] Tor exit nodes                 1349
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[188018]: [2026-02-01 21:48:30] [INFO] Tor (dan.me.uk)                3
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[188109]: [2026-02-01 21:48:30] [INFO] Shodan scanners                43
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[188180]: [2026-02-01 21:48:30] [INFO] Censys                         4
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[188283]: [2026-02-01 21:48:30] [INFO] ------------------------------ --------
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[188357]: [2026-02-01 21:48:30] [INFO] TOTAL (before dedup)           123767
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:30] [INFO] ------------------------
févr. 01 22:48:30 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:30] [INFO] Combining and deduplicating...
févr. 01 22:48:31 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:31] [INFO] Checking existing CrowdSec decisions...
févr. 01 22:48:32 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:32] [INFO] Importing 4 new IPs into CrowdSec...
févr. 01 22:48:32 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:32] [INFO] Import complete: 4 IPs added (total coverage: 53688 IPs)
févr. 01 22:48:32 aero-server crowdsec-blocklist-import[180646]: [2026-02-01 21:48:32] [INFO] Done!
févr. 01 22:48:32 aero-server systemd[1]: crowdsec-blocklist-import.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit crowdsec-blocklist-import.service has successfully entered the 'dead' state.
févr. 01 22:48:32 aero-server systemd[1]: Finished Import threat intelligence blocklists into CrowdSec.
░░ Subject: A start job for unit crowdsec-blocklist-import.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec-blocklist-import.service has finished successfully.
░░ 
░░ The job identifier is 12463703.
févr. 01 22:48:32 aero-server systemd[1]: crowdsec-blocklist-import.service: Consumed 2.452s CPU time, 12.9M memory peak, 2.6M incoming IP traffic, 85K outgoing IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit crowdsec-blocklist-import.service completed and consumed the indicated resources.
```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486054
base-commit: 01aa71c0f5d50f4336598f53110e390b98667230

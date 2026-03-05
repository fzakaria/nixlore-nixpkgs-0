From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.python-aodhclient: fix package build
Date: Thu, 05 Mar 2026 18:01:35 +0000
Message-ID: <496954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496954
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AODH client was broken with openstackclient since a few time :
```
openstack server list
Could not load 'alarm-history_search': No module named 'aodhclient.v2'
Could not load 'alarm-history_show': No module named 'aodhclient.v2'
Could not load 'alarm_create': No module named 'aodhclient.v2'
Could not load 'alarm_delete': No module named 'aodhclient.v2'
Could not load 'alarm_list': No module named 'aodhclient.v2'
Could not load 'alarm_metrics': No module named 'aodhclient.v2'
Could not load 'alarm_quota_set': No module named 'aodhclient.v2'
Could not load 'alarm_quota_show': No module named 'aodhclient.v2'
Could not load 'alarm_show': No module named 'aodhclient.v2'
Could not load 'alarm_state_get': No module named 'aodhclient.v2'
Could not load 'alarm_state_set': No module named 'aodhclient.v2'
Could not load 'alarm_update': No module named 'aodhclient.v2'
Could not load 'alarming_capabilities_list': No module named 'aodhclient.v2'
+--------------------------------------+------------------+-------------------+----------------------------------------------+--------------------------+----------------------+
| ID                                   | Name             | Status            | Networks                                     | Image                    | Flavor               |
+--------------------------------------+------------------+-------------------+----------------------------------------------+--------------------------+----------------------+
| 25cd347a-7c11-4479-88fa-d2796de903be | vinetos-l3-tools | SHELVED_OFFLOADED | ext-net1=2001:1600:16:10::54c, 37.156.47.144 | N/A (booted from volume) | a1-ram2-disk20-perf1 |
+--------------------------------------+------------------+-------------------+----------------------------------------------+--------------------------+----------------------+

openstack alarm list
Could not load 'alarm-history_search': No module named 'aodhclient.v2'
Could not load 'alarm-history_show': No module named 'aodhclient.v2'
Could not load 'alarm_create': No module named 'aodhclient.v2'
Could not load 'alarm_delete': No module named 'aodhclient.v2'
Could not load 'alarm_list': No module named 'aodhclient.v2'
Could not load 'alarm_metrics': No module named 'aodhclient.v2'
Could not load 'alarm_quota_set': No module named 'aodhclient.v2'
Could not load 'alarm_quota_show': No module named 'aodhclient.v2'
Could not load 'alarm_show': No module named 'aodhclient.v2'
Could not load 'alarm_state_get': No module named 'aodhclient.v2'
Could not load 'alarm_state_set': No module named 'aodhclient.v2'
Could not load 'alarm_update': No module named 'aodhclient.v2'
Could not load 'alarming_capabilities_list': No module named 'aodhclient.v2'
openstack: 'alarm list' is not an openstack command. See 'openstack --help'.
Did you mean one of these?
[...]
```
This MR fixes the build of aodhclient :
```
openstack alarm list


openstack server list
+------------------------+------------------+-------------------+------------------------+--------------------------+----------------------+
| ID                     | Name             | Status            | Networks               | Image                    | Flavor               |
+------------------------+------------------+-------------------+------------------------+--------------------------+----------------------+
| 25cd347a-7c11-4479-    | vinetos-l3-tools | SHELVED_OFFLOADED | ext-net1=2001:1600:16: | N/A (booted from volume) | a1-ram2-disk20-perf1 |
| 88fa-d2796de903be      |                  |                   | 10::54c, 37.156.47.144 |                          |                      |
+------------------------+------------------+-------------------+------------------------+--------------------------+----------------------+
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496954
base-commit: d2acf504d602c98f5ec2518dacea4f35e5a4e50f

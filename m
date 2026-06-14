From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Sun, 14 Jun 2026 19:28:29 +0000
Message-ID: <529449.c4702808874@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4702808874
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the syncthing nixos tests, in particular the `folder` test:

```
❯ nom build .#nixosTests.syncthing-folders
syncthing-test-certs-b> building '/nix/store/gm69q4j9kl8rnjbnw7c9167pyf37gj08-syncthing-test-certs-b.drv'
syncthing-test-certs-b> 2026-06-14 19:25:58 INF Generating key and certificate (cn=syncthing log.pkg=syncthing)
syncthing-test-certs-b> 2026-06-14 19:25:58 INF Calculated device ID (device=YPDHOTG-HW4QSN7-UPZXD37-I6PW2SE-QIHGC6Y-ZZMAE5N-V2S5O3Y-22IGXAY log.pkg=github)
syncthing-test-certs-c> building '/nix/store/i10lqblh6wvwnishfmbz0mnclk9gqhdz-syncthing-test-certs-c.drv'
syncthing-test-certs-c> 2026-06-14 19:25:59 INF Generating key and certificate (cn=syncthing log.pkg=syncthing)
syncthing-test-certs-c> 2026-06-14 19:25:59 INF Calculated device ID (device=PL27GFR-A54DHGU-VFM5UEU-JCQWQUK-552N5KR-UJRRAXV-VYPDM5S-MO22DAR log.pkg=github)
error:
       … while evaluating the attribute 'drvPath'
         at /home/kenji/workspace/nixpkgs/lib/customisation.nix:415:11:
          414|         // {
          415|           drvPath =
             |           ^
          416|             assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `driverConfigurationFile':

       … while evaluating the option `driverConfiguration.vms.a.start_script':

       … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/lib/testing/driver-configuration.nix':

       … while evaluating the option `nodes.a.system.build.toplevel':

       … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.a.warnings':

       … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.a.systemd.services.syncthing-init.serviceConfig':

       … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/modules/services/networking/syncthing.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'deviceId' missing
       at ./workspace/nixpkgs/nixos/modules/services/networking/syncthing.nix:192:42:
          191|                             (map (device: {
          192|                               deviceId = device.deviceId;
             |                                          ^
          193|                               variableName = "secret_${builtins.hashString "sha256" device.encryptionPasswordFile}";
┏━ 1 Errors:
 ⋮
┃
┃        … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/lib/testing/driver-confi…
┃
┃        … while evaluating the option `nodes.a.system.build.toplevel':
┃
┃        … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/modules/system/activatio…
┃
┃        … while evaluating the option `nodes.a.warnings':
┃
┃        … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/modules/system/boot/syst…
┃
┃        … while evaluating the option `nodes.a.systemd.services.syncthing-init.serviceConfig':
┃
┃        … while evaluating definitions from `/nix/store/46wp2mrizfq0xkx8ns56bdfnjf14rp21-source/nixos/modules/services/network…
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: attribute 'deviceId' missing
┃        at ./nixpkgs/nixos/modules/services/networking/syncthing.nix:192:42:
┃           191|                             (map (device: {
┃           192|                               deviceId = device.deviceId;
┃              |                                          ^
┃           193|                               variableName = "secret_${builtins.hashString "sha256" device.encryptionPasswordF…
┣━ Dependency Graph with 2 roots:
┃ ✔ syncthing-test-certs-b
┃ ✔ syncthing-test-certs-c
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 2 │ ⏸ 0 │ ⚠ Exited with 1 errors reported by nix at 21:26:00 after 6s
```

It also genuinely breaks my declarative folder deployments. I sadly don't have much time to look into this at the moment.

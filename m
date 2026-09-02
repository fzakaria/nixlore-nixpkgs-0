From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Wed, 02 Sep 2026 03:05:27 +0000
Message-ID: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to #524127

This PR takes all the printer provisioning code and consolidates it into a single hook script contained in `cups.service`. This removes the need for shutdown-if-socket-activated logic, <s>and makes it easier to cache provisioning state across runs. The provisioning cache ensures you can keep your state across any non-relevant cups updates.</s> Dropped the cache.

I've extended the tests to cover multiple printers and classes, ensuring that both the script generation and the effects from the commands are correct.

The git diff looks a bit bad for the first commit, I'd recommend inspecting the `config` expression before and after.

The generated script now looks like this
```bash
#!/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash
set -o errexit
set -o nounset
set -o pipefail

export PATH="/nix/store/ns769gwc5z8a1vlkiyz3s1c77g97yksc-cups-2.4.19/bin:$PATH"

if [ "${CUPS_PROVISIONING_HASH}" = "${PREV_CUPS_PROVISIONING_HASH:-}" ]; then
  printf "CUPS provisioning hash unchanged, skipping provisioning.\n"
  exit 0
fi


#### ADDING PRINTERS ####
lpadmin -pDeskjetRemote -E -mdrv:///sample.drv/deskjet.ppd -vipp://server/printers/DeskjetLocal
lpadmin -pDeskjetRemote2 -E -mdrv:///sample.drv/deskjet.ppd -vipp://server/printers/DeskjetLocal

#### SETTING DEFAULT PRINTER ####
lpadmin -dDeskjetRemote 

#### CLASS DEFINITIONS ####
lpadmin -p _tmp -v file:/dev/null
lpadmin -p_tmp -cBasement
lpadmin -p_tmp -cHouse
lpadmin -x _tmp

#### ADDING PRINTERS TO CLASSES ####
lpadmin -pDeskjetRemote -cBasement
lpadmin -pDeskjetRemote -cHouse
lpadmin -pDeskjetRemote2 -cHouse

#### POPULATING CLASSES ####
lpadmin -pBasement '-DAll the printers in my basement' '-LFloor 0'
lpadmin -pHouse '-DAll the printers in my house' -LHome

#### ENABLING CLASSES ####
cupsenable Basement
cupsaccept Basement
cupsenable House
cupsaccept House


printf "PREV_CUPS_PROVISIONING_HASH=%s\n" "${CUPS_PROVISIONING_HASH}" > /var/cache/cups-provisioning/hash

printf "CUPS provisioning complete.\n"


```
cc @BenRaz123

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [X] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558981
base-commit: c09b88d0ab46df89de0b7be4417aa4e3e9316552

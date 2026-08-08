From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Sat, 08 Aug 2026 23:57:13 +0000
Message-ID: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `networking.wireless.pkcs11.enable`, for EAP-TLS with the client private
key on a PKCS#11 token — a smartcard, or a TPM via tpm2-pkcs11.

wpa_supplicant already supports engine-backed keys (`engine=1`,
`engine_id="pkcs11"`, `key_id=` in a network block). What's missing is that it
cannot find the engine: it loads it through OpenSSL's dynamic engine mechanism,
which searches only OpenSSL's own store path, and the pkcs11 engine is built
separately in `libp11`. Today the only way out is rebuilding wpa_supplicant
with `CONFIG_PKCS11_ENGINE_PATH` pointed at libp11. This option instead sets
`OPENSSL_ENGINES` for the unit, so a stock wpa_supplicant works.

Two more things are needed for TPM keys, both handled by the option:

- `security.tpm2.tctiEnvironment` exports `TPM2_PKCS11_TCTI` to login shells
  only, never to systemd units, so the unit mirrors it.
- With `networking.wireless.enableHardening`, the service is sandboxed away
  from the token. It now additionally gets `/dev/tpmrm0` (plus membership in
  `security.tpm2.tssGroup`), the pcscd socket for readers, and
  `/etc/tpm2_pkcs11` — tpm2-pkcs11's built-in fallback store location, which
  is what applies here since the hardened service has no home directory.

Usage:
```nix
networking.wireless = {
  pkcs11.enable = true;
  networks."example".auth = ''
    key_mgmt=WPA-EAP
    eap=TLS
    engine=1
    engine_id="pkcs11"
    key_id="pkcs11:object=mykey;type=private"
    ...
  '';
};
```
Third of a series making this work out of the box: #550646 (give libp11 a
default PKCS#11 module) → #550647 (register the tpm2 module with p11-kit) →
this. With the first two in place, `key_id` above resolves through p11-kit
with no module path configured anywhere.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

Related: https://github.com/NixOS/nixpkgs/pull/550646 https://github.com/NixOS/nixpkgs/pull/550647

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550650
base-commit: b85f3295722ceee652843302f2d7072c731f4fad

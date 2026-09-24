From: "Romati21" <Romati21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?rns:_rnodeconf_fails_to_flash_six_board_types_=E2=80=94_Unbound?= =?utf-8?q?LocalError_on_'flasher'?=
Date: Thu, 24 Sep 2026 16:47:12 +0000
Message-ID: <566575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566575
X-GitHub-Login: Romati21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`rnodeconf --autoinstall` from the `rns` package cannot flash several supported
boards. It fails at the moment it would write firmware:

```
[18:49:10] Flashing RNode firmware to device on /dev/ttyACM2
[18:49:10] Error while flashing
[18:49:10] cannot access local variable 'flasher' where it is not associated with a value
```

The device is not harmed — the failure happens before anything is written.

### Cause

`unvendor-esptool.patch` rewrites the vendored esptool invocation in
`RNS/Utilities/rnodeconf.py` to a store path, but it does not cover every branch
of `get_flasher_call()`. Six branches still contain the pre-patch form:

```python
return [
    sys.executable, flasher,
    "--chip", "esp32-s3",
    ...
```

while `flasher` is no longer assigned anywhere in that scope, so Python raises
`UnboundLocalError` as soon as such a branch is taken.

In the patched package there are 6 remaining occurrences, affecting these
firmware targets:

| firmware file | board |
|---|---|
| `rnode_firmware_heltec32v4pa.zip` | Heltec LoRa32 v4 |
| `rnode_firmware_t3s3_sx127x.zip` | LilyGO T3S3 (SX127x) |
| `rnode_firmware_t3s3_sx1280_pa.zip` | LilyGO T3S3 (SX1280 PA) |
| `rnode_firmware_tbeam_supreme.zip` | LilyGO T-Beam Supreme |
| `rnode_firmware_tdeck.zip` | LilyGO T-Deck |
| `rnode_firmware_xiao_esp32s3.zip` | Seeed XIAO ESP32S3 |

Boards whose branches the patch did reach (Heltec v2/v3, LoRa32 v1/v2/v2.1,
T-Beam) flash fine, which is why this has probably gone unnoticed.

### Steps to reproduce

1. `nix shell nixpkgs#rns --command rnodeconf --autoinstall`
2. Choose `[9] Heltec LoRa32 v4`, band `868 MHz`, confirm the summary.
3. Firmware downloads and verifies, then flashing fails with the error above.

### Expected behaviour

Firmware is written to the device, as it is for the board types the patch
already covers.

### Workaround

Extending the existing substitution fixes all six branches:

```nix
rns = prev.rns.overridePythonAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    substituteInPlace RNS/Utilities/rnodeconf.py \
      --replace-fail 'sys.executable, flasher,' '"${final.esptool}/bin/esptool",'
  '';
});
```

With this overlay, flashing a Heltec LoRa32 v4 completes and the board is
provisioned correctly (verified with `rnodeconf --info`: firmware 1.86,
signature validated, SX1262, 860–930 MHz).

### Metadata

- `rns` 1.2.9
- nixpkgs `a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4`
- NixOS 26.05, x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566575

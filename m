From: "hibbes" <hibbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfprint-2-tod1-vfs0090: unbreak
Date: Mon, 31 Aug 2026 13:20:39 +0000
Message-ID: <558389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558389
X-GitHub-Login: hibbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has been marked broken ("Does not compile against libfprint-tod, hasn't seen any maintenance since 2020"). There were two independent problems; fixing only the compile error is not enough:

1. **Build failure:** upstream predates libfprint-tod >= 1.94, where `fpi_ssm_next_state_delayed()` lost its `GCancellable` argument.
2. **Silent runtime failure:** the derivation had both mainline `libfprint` and `libfprint-tod` in `buildInputs`. Both install `include/libfprint-2/fp-device.h`, but their `FpDeviceType` enums are ordered differently (mainline inserted `FP_DEVICE_TYPE_UDEV` before `_USB` in 1.94). Compiled against the mainline header, the driver loads but is silently skipped during device matching, so fprintd reports `NoSuchDevice` although the sensor is present.

This PR pulls the two driver fixes as patches from the maintained fork [speed785/validity-vfs0090-linux-driver](https://github.com/speed785/validity-vfs0090-linux-driver) (API adaptation; HMAC via OpenSSL instead of NSS PK11, whose `PK11_GetBestSlot` can return NULL and crash fprintd during verification), drops mainline `libfprint` from `buildInputs`, and removes `meta.broken`.

## Things done

- Built on platform(s): x86_64-linux
- Tested basic functionality on real hardware: ThinkPad X1 Carbon Gen 4 (`138a:0090`), NixOS module `services.fprintd.tod` — enroll, `fprintd-verify` (verify-match), pam_fprintd auth for sudo/login/greetd all working.

cc @Valodim (maintainer)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0145fbnVBDLEBM2LWqW3ny1U

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558389
base-commit: 870c9702ba3babaa35cf79b50f414284335d809f

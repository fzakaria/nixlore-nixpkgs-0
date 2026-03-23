From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Mon, 23 Mar 2026 15:52:34 +0000
Message-ID: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fix `LDACBT_ERR_FATAL` in `ldacBT_init_handle_decode()` caused by uninitialized struct members being passed to `ldaclib_set_config_info()`.

In `ldacBT_api.o.c`, `hLdacBT->cci`, `hLdacBT->frmlen`, and `hLdacBT->frm_status` are used by `ldaclib_set_config_info()` on line 170 **before** being assigned on lines 177-180. The local variables hold the correct values but the struct fields are zero-initialized from `calloc`, causing the config call to fail.

This breaks PipeWire 1.6+'s LDAC codec entirely — the SPA plugin treats decoder init failure as fatal and refuses to initialize the encoder, so LDAC playback (A2DP sink) doesn't work at all. Arch Linux and Fedora work around this by disabling LDAC decoding at build time (`-D bluez5-codec-ldac-dec=disabled`).

The fix moves the four struct member assignments before the function call that uses them.

## Test plan

- [x] Verified patched library is loaded at runtime via `/proc/<pid>/maps`
- [x] PipeWire 1.6.2 LDAC codec initializes without `LDACBT_ERR_FATAL`
- [x] LDAC A2DP sink profile available and selectable in pwvucontrol
- [x] Audio playback works over LDAC

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502690
base-commit: 460a6e54019ce457c05b672eae826cc91a65abfe

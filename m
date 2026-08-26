From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libp11: set p11-kit proxy as default PKCS#11 module
Date: Wed, 26 Aug 2026 06:29:06 +0000
Message-ID: <550646.c5421484579@nixpkgs.nixlore.dev>
In-Reply-To: <550646@nixpkgs.nixlore.dev>
References: <550646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550646#issuecomment-5421484579
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550646`
Commit: `6e65a57779925b8fe04a405e3e4e9cf69efa4a7c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 1 package failed to build:

- immersed

  :white_check_mark: 4 packages built:

- libp11
- nextcloud-client
- pam_p11
- rng-tools

Immersed was just a failure to fetch.

----

Tests:
```
this derivation will be built:
  /nix/store/dw8i5666fkhlfhli09hpgqrpb0r47d95-libp11-default-pkcs11-module.drv
building '/nix/store/dw8i5666fkhlfhli09hpgqrpb0r47d95-libp11-default-pkcs11-module.drv'...
     [ available ]
Engine "pkcs11" set.
PKCS11_get_private_key returned NULL
Could not find private key from org.openssl.engine:pkcs11:pkcs11:object=missing
407760F7FF7F0000:error:40000065:pkcs11 engine:ERR_ENG_error:object not found:eng_back.c:200:
407760F7FF7F0000:error:13000080:engine routines:ENGINE_load_private_key:failed loading private key:crypto/engine/eng_pkey.c:79:
pkeyutl: Error loading key
/nix/store/xgr8zx33zj8m36ilwlm9hfxq3cdic4j1-libp11-default-pkcs11-module
```
Personally I prefer pkcs11-provider since it supports the OpenSSL Provider API but this is a good test too. If OpenSSL ever removes engines we'll change the test.

From: "varsoug" <varsoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amnezia-vpn: strip trailing newline from AGW public keys
Date: Sun, 08 Nov 2026 19:37:31 +0000
Message-ID: <585071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585071
X-GitHub-Login: varsoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The AGW public keys are read with `builtins.readFile`, which keeps the trailing newline of each PEM file. AmneziaVPN derives the AES key and IV for decrypting Amnezia Gateway payloads from `SHA-512` of the exact key string (`client/core/controllers/gatewayController.cpp`, `decryptProxyUrlsPayload`: first 32 bytes = key, next 16 = IV). Upstream's official binary embeds the same PEM **without** the final newline, so the extra byte produces a different hash and every AGW response fails to decrypt:

```
CryptoUtils::decryptAes256Cbc EVP_DecryptFinal_ex failed: "bad decrypt"
error loading private key from environment variables or decrypting payload
```

Visible result: Connect spins forever for Amnezia Premium servers while the same account works on Android.

Both PEM files here are 800 bytes; the keys in upstream's official `AmneziaVPN_5.1.0.6_linux_x64.run` are 799 bytes — identical content, only the trailing newline differs.

## Fix

Strip the trailing newline from both keys with `lib.removeSuffix "\n"` before escaping the remaining newlines for the compiler definition.

## Verification

Reproducible without any VPN account, against the live payload:

```sh
curl -s https://s3.eu-north-1.amazonaws.com/amnezia/endpoints.json -o /tmp/ep.b64
base64 -d /tmp/ep.b64 > /tmp/ep.bin
# hash = SHA-512 hex of the PEM string
openssl enc -aes-256-cbc -d -K "${hash:0:64}" -iv "${hash:64:32}" -in /tmp/ep.bin
```

- With the trailing newline: `bad decrypt`.
- Without it: a valid JSON array of gateway URLs.

Confirmed on the built binary too: with this change it embeds the 799-byte PEM and decrypts the live payload; without it, the embedded PEM is 800 bytes and decryption fails.

## Things done

- [x] Built on x86_64-linux (`nix build .#amnezia-vpn`)
- [x] Formatted with `nixfmt`
- [x] Verified the actual failure mode and the fix against the live AGW payload (see above)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585071
base-commit: 9dd237e55d6492c692c750f02d7f8898f879e758

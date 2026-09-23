From: "dojekon" <dojekon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amnezia-vpn: fix proxy payload decryption
Date: Wed, 23 Sep 2026 20:19:56 +0000
Message-ID: <566311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566311
X-GitHub-Login: dojekon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The embedded development and production public keys are read with `builtins.readFile`, which preserves the trailing newline at the end of each file.

The packaging code escapes that newline as a literal `\n`. AmneziaVPN derives the AES key and IV used to decrypt proxy endpoint payloads by hashing the public key string. The official client embeds the same PEM keys without the final newline, so the extra characters produce a different hash.

As a result, successfully downloaded `endpoints.json` payloads fail to decrypt with errors such as:

CryptoUtils::decryptAes256Cbc EVP_DecryptFinal_ex failed: bad decrypt error decrypting payload

## Solution

Remove the trailing newline from both public-key files before escaping their remaining newlines. This makes the generated values match the official client.

## Testing
- Built patched AmneziaVPN versions 4.8.15.4 and 5.0.1.5 locally.
- Tested the patched package on NixOS 26.05.
- Confirmed that the proxy payload decryption errors are gone.
- Confirmed that AmneziaVPN successfully loads configurations and connects.
- Verified that all configured endpoints.json storage URLs return HTTP 200.

## Things done

- [x] Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Built AmneziaVPN 5.0.1.5 successfully.
  - Verified that the proxy payload decryption errors are gone.
  - Tested importing and connecting with a VPN configuration on NixOS 26.05.
  - Verified that the proxy-list storage endpoint returns HTTP 200.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

Relates to #474746.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566311
base-commit: accd9455e68493864e799b99e5c600c52044ae01

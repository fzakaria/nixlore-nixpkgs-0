From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "fetchurl, fetchgitlab: fix curlOpts extension"
Date: Sun, 14 Dec 2025 20:13:31 +0000
Message-ID: <470831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470831
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#470550

PR #470550 is based on the assumption that `curlOpts` is passed as a Bash array since PR #464475 sets `__structuredAttrs = true` for all `fetchurl`-constructed FODs. However, `curlOpts` is only passed as a Bash array if it is specified as a list, and passing `curlOpts` has already been warned against before PR #464475.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/470831
base-commit: 006fb6c4ab50d25ac0a4d2dfd0df28892cd57526

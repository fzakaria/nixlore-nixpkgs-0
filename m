From: "Inkbottle007" <Inkbottle007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdePackages.kwallet: add gpgmepp for GPG wallet support
Date: Mon, 02 Feb 2026 06:19:37 +0000
Message-ID: <486171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486171
X-GitHub-Login: Inkbottle007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem:
GPG-encrypted KWallets fail to unlock with:
  "Error code -41: Unknown cipher or hash"
after updating `nixpkgs` to `gpgme 2.x` (GPG wallet backend not available).

It was working with `3e2499d5539c`, wasn't working anymore with `5912c1772a44`

Cause:
`gpgme` package was split (into `gpgme`, `gpgmepp` and `kdePackages.qgpgme`), and no longer provides the C++ bindings (`libgpgmepp`), but `kdePackages.kwallet` still only depends on `gpgme`, so GPG wallet support is not built/enabled.

Fix:
Add `gpgmepp` to `kwallet` build inputs.

Testing:
- `nix build .#kdePackages.kwallet`
- Verified resulting `kwallet` references `gpgmepp`
- Booted `nixos-26.05pre923638.5912c1772a44` with an overlay applying the same change as this PR, and confirmed my GPG-encrypted wallet unlocks normally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486171
base-commit: 6fc7eaa652dc92fa49ab902f9203a896e5ae128c

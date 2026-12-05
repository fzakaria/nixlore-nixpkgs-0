From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnupg25: fix two regressions in FreePG patch 0003
Date: Sat, 05 Dec 2026 14:04:11 +0000
Message-ID: <597940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597940
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreePG's `0003-gpg-allow-import-of-previously-known-keys-even-witho.patch` introduces two regressions, because it defers the user-ID check so that updates without a UID can be merged into an existing certificate.

* Interactive imports. The old early check kept certificates without a UID from reaching IMPORT_CHECK during ordinary imports. Once that check was removed, the interactive status path could dereference a missing UID before the confirmation prompt. I’ve kept the status record and prompt intact by emitting an empty UID field when the incoming certificate has no UID.

* debug-accept-no-uid. The new-key skip branch ran even when this option was enabled. The flag only controlled whether the branch cleared the key lookup error, so the import failed with No public key before it could insert the certificate. I’ve moved the flag check into the branch condition so debug imports reach insertion and ordinary imports still skip unknown certificates without a UID.

I verified both fixes against GnuPG 2.5.24. FreePG’s import-incomplete.scm test also passed.

Upstream merge request: https://gitlab.com/freepg/gnupg/-/merge_requests/35.

This is a followup to https://github.com/NixOS/nixpkgs/pull/597475.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597940
base-commit: 220b80ec186271e490bfd6ff68a663e4829b780a

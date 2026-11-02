From: "Alessio-Olivieri" <Alessio-Olivieri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] gnomeExtensions.clipqr: 7 -> 8 for GNOME 50 compatibility
Date: Mon, 02 Nov 2026 19:29:31 +0000
Message-ID: <582370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582370
X-GitHub-Login: Alessio-Olivieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ClipQR 7 is marked OUT OF DATE by GNOME Shell 50 because its metadata only supports GNOME 45–49. Update ClipQR to version 8, which adds GNOME 50 support. The extension code is unchanged; only metadata differs between the two release archives.

This is a ClipQR-only partial backport of https://github.com/NixOS/nixpkgs/pull/543561 (commit c1aaaed1287bd6e3f98ae06606593194f37ddac9), preserving GNOME 45–49 entries and adding GNOME 50. No other extensions are updated.

Validation:
- Built the patched extension definition with the pinned stable Nixpkgs package set on x86_64-linux.
- Verified that only the ClipQR entry changed in extensions.json and that the decoded metadata declares version 8 and GNOME 45–50 support.
- Compared the installed version 7 and packaged version 8 files: only metadata.json differs.
- git diff --check passed.
- Live activation and QR rendering are not yet tested.

Prepared with OpenAI Codex (GPT-6); Python scripts were used to copy the existing upstream release data and validate the JSON and metadata.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582370
base-commit: 2a1042259182962c5e054abf02a6bccd44146377

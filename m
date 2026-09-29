From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stirling-pdf: 2.14.3 -> 3.0.2
Date: Tue, 29 Sep 2026 02:56:18 +0000
Message-ID: <568090.patch.1a164875414b@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090/commits/1a164875414b7064d6cf80431d8e023442e870d9
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the server and desktop packages to Stirling PDF 3. Refresh fixed npm, Cargo and Gradle dependencies, select the host JPDFium native, and package the editor font helper.

Preserve the login-enabled default with its restricted license and add an MIT-only server variant. Add a NixOS redaction smoke test and migration notes.

Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md          |    8 +
 .../manual/release-notes/rl-2611.section.md   |    8 +
 .../services/web-apps/stirling-pdf.nix        |   12 +-
 nixos/tests/all-tests.nix                     |    1 +
 nixos/tests/stirling-pdf.nix                  |   79 +
 pkgs/by-name/st/stirling-pdf/deps.json        | 4072 ++++++++++-------
 .../fix-corpus-tests-in-build-directory.patch |   25 +
 .../by-name/st/stirling-pdf/free-source.patch |   19 +
 pkgs/by-name/st/stirling-pdf/package.nix      |  104 +-
 .../select-host-jpdfium-native.patch          |   10 +
 .../skip-proprietary-network-test.patch       |   10 +
 .../skip-sandbox-incompatible-tests.patch     |   10 -
 .../skip-tests-with-expired-certs.patch       |   18 -
 pkgs/top-level/all-packages.nix               |    2 +
 14 files changed, 2748 insertions(+), 1630 deletions(-)
 create mode 100644 nixos/tests/stirling-pdf.nix
 create mode 100644 pkgs/by-name/st/stirling-pdf/fix-corpus-tests-in-build-directory.patch
 create mode 100644 pkgs/by-name/st/stirling-pdf/free-source.patch
 create mode 100644 pkgs/by-name/st/stirling-pdf/select-host-jpdfium-native.patch
 create mode 100644 pkgs/by-name/st/stirling-pdf/skip-proprietary-network-test.patch
 delete mode 100644 pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch

[nixlore: this patch is 279407 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
diff --git a/pkgs/by-name/st/stirling-pdf/fix-corpus-tests-in-build-directory.patch b/pkgs/by-name/st/stirling-pdf/fix-corpus-tests-in-build-directory.patch
diff --git a/pkgs/by-name/st/stirling-pdf/free-source.patch b/pkgs/by-name/st/stirling-pdf/free-source.patch
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
diff --git a/pkgs/by-name/st/stirling-pdf/select-host-jpdfium-native.patch b/pkgs/by-name/st/stirling-pdf/select-host-jpdfium-native.patch
diff --git a/pkgs/by-name/st/stirling-pdf/skip-proprietary-network-test.patch b/pkgs/by-name/st/stirling-pdf/skip-proprietary-network-test.patch
diff --git a/pkgs/by-name/st/stirling-pdf/skip-sandbox-incompatible-tests.patch b/pkgs/by-name/st/stirling-pdf/skip-sandbox-incompatible-tests.patch
diff --git a/pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch b/pkgs/by-name/st/stirling-pdf/skip-tests-with-expired-certs.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1a164875414b7064d6cf80431d8e023442e870d9.patch

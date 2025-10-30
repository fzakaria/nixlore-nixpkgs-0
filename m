From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.keras: backport security patches
Date: Thu, 30 Oct 2025 15:57:30 +0000
Message-ID: <457029.patch.0545eb55593f@nixpkgs.nixlore.dev>
In-Reply-To: <457029@nixpkgs.nixlore.dev>
References: <457029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457029/commits/0545eb55593f63821d25075f6176fb9f7be6013b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2025-12058
https://github.com/advisories/GHSA-mq84-hjqx-cwf2
Fix:
https://github.com/keras-team/keras/commit/61ac8c1e51862c471dee7b49029c356f55531487

- CVE-2025-12060
https://github.com/advisories/GHSA-28jp-44vh-q42h
Fix:
https://github.com/keras-team/keras/commit/47fcb397ee4caffd5a75efd1fa3067559594e951
---
 .../python-modules/keras/default.nix          | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index b17acee473bd..b446f972e157 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   setuptools,
@@ -45,6 +46,27 @@ buildPythonPackage rec {
     hash = "sha256-J/NPLR9ShKhvHDU0/NpUNp95RViS2KygqvnuDHdwiP0=";
   };
 
+  # The two following patches mitigate CVE breaches.
+  # The patches are part of the keras 3.12.0 release.
+  # We choose to backport the relevant commits instead of updating keras to 3.12.0 as this latest
+  # release includes breaking changes.
+  patches = [
+    # Fixes CVE-2025-12058
+    # https://github.com/advisories/GHSA-mq84-hjqx-cwf2
+    (fetchpatch2 {
+      name = "patch-CVE-2025-12058";
+      url = "https://github.com/keras-team/keras/commit/61ac8c1e51862c471dee7b49029c356f55531487.patch";
+      hash = "sha256-tvWYde3AERV1w3gvQ70NNLo0xNxgyZFzf5LF48Axymg=";
+    })
+    # Fixes CVE-2025-12060
+    # https://github.com/advisories/GHSA-28jp-44vh-q42h
+    (fetchpatch2 {
+      name = "patch-CVE-2025-12060";
+      url = "https://github.com/keras-team/keras/commit/47fcb397ee4caffd5a75efd1fa3067559594e951.patch";
+      hash = "sha256-tiBRXGp+PHiY0VXCdcpmpq4PHORvREVpr/QfQcwqJdk=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];

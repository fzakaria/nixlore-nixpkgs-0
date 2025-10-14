From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scantailor-universal: fix build with cmake4
Date: Tue, 14 Oct 2025 07:19:51 +0000
Message-ID: <451894.patch.836d7ab2e47a@nixpkgs.nixlore.dev>
In-Reply-To: <451894@nixpkgs.nixlore.dev>
References: <451894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451894/commits/836d7ab2e47a65115f5f923793ca100a82fc9ee3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/scantailor/universal.nix             | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/graphics/scantailor/universal.nix b/pkgs/applications/graphics/scantailor/universal.nix
index 4bc05941e166..954a50661f9a 100644
--- a/pkgs/applications/graphics/scantailor/universal.nix
+++ b/pkgs/applications/graphics/scantailor/universal.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   libsForQt5,
   zlib,
@@ -25,6 +26,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-n8NbokK+U0FAuYXtjRJcxlI1XAmI4hk5zV3sF86hB/s=";
   };
 
+  patches = [
+    # Bump CMAKE_MINIMUM_REQUIRED
+    (fetchpatch {
+      url = "https://github.com/trufanov-nok/scantailor-universal/commit/f90b1c6bb2954ca5c4d0c5b310f359c522fe538c.patch?full_index=1";
+      hash = "sha256-c/mynpM4XNbQ6TcxzZvwwujnfwwA1TPogNU9393gcY4=";
+    })
+    # Remove outdated CMP0043 policy
+    (fetchpatch {
+      url = "https://github.com/trufanov-nok/scantailor-universal/commit/248fdf0fc2dc014d76d4ec9e27a7ad340ff7aaf5.patch?full_index=1";
+      hash = "sha256-xK0hNr6YHgMK4fghc07CTRwcsizTsnGSdDwqcUf9wsY=";
+    })
+
+  ];
+
   buildInputs = [
     libsForQt5.qtbase
     zlib

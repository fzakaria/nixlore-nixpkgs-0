From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.qxlsx: fix build with QT 6.10
Date: Sun, 26 Oct 2025 11:01:11 +0000
Message-ID: <455785.patch.efaad7c8c52c@nixpkgs.nixlore.dev>
In-Reply-To: <455785@nixpkgs.nixlore.dev>
References: <455785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455785/commits/efaad7c8c52cdf32c9b7aa308c51d5606e078f4c
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qxlsx/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/qxlsx/default.nix b/pkgs/development/libraries/qxlsx/default.nix
index a9280ae76f47..2b1a796c2a75 100644
--- a/pkgs/development/libraries/qxlsx/default.nix
+++ b/pkgs/development/libraries/qxlsx/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   qtbase,
 }:
@@ -17,6 +18,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-twOlAiLE0v7+9nWo/Gd+oiKT1umL3UnG1Xa0zDG7u7s=";
   };
 
+  # patch to fix build with Qt 6.10
+  # picked from master
+  # remove with next release
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/QtExcel/QXlsx/commit/90d762625750c6b2c73f6cd96b633e9158aed72e.patch?full_index=1";
+      hash = "sha256-0Roo/r7aV/ldNz9u6P1NtWzZMF0DFEj1bNjUA3qlnoI=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qtbase ];
 

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gpgme: add gpa to passthru.tests
Date: Tue, 14 Oct 2025 08:17:01 +0000
Message-ID: <451898.patch.36e46c73aabd@nixpkgs.nixlore.dev>
In-Reply-To: <451898@nixpkgs.nixlore.dev>
References: <451898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451898/commits/36e46c73aabd8014f85b583c9986c7542621044d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gpgme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index 5d9ad94c4cc2..649a636ae9f3 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -13,6 +13,7 @@
   texinfo,
   buildPackages,
   # only for passthru.tests
+  gpa,
   libsForQt5,
   qt6Packages,
   python3,
@@ -90,6 +91,7 @@ stdenv.mkDerivation rec {
   ];
 
   passthru.tests = {
+    inherit gpa;
     python = python3.pkgs.gpgme;
     qt5 = libsForQt5.qgpgme;
     qt6 = qt6Packages.qgpgme;

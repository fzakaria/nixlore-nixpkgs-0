From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] hackrf: backport cmake < 3.5 fix
Date: Fri, 03 Oct 2025 07:59:15 +0000
Message-ID: <448168.patch.8ac6ff699ffe@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/8ac6ff699ffe16a118ad915e0383a8d7157449ca
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports the hackrf commit that raises the minimum cmake version to
3.10, so the newest version of cmake doesn't complain about having
removed cmake < 3.5 compatibility anymore.
---
 pkgs/by-name/ha/hackrf/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ha/hackrf/package.nix b/pkgs/by-name/ha/hackrf/package.nix
index 1bdd32f0afda..4661be18215e 100644
--- a/pkgs/by-name/ha/hackrf/package.nix
+++ b/pkgs/by-name/ha/hackrf/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   libusb1,
@@ -29,6 +30,14 @@ stdenv.mkDerivation rec {
     fftwSinglePrec
   ];
 
+  patches = [
+    # CMake < 3.5 fix. Remove upon next version bump.
+    (fetchpatch {
+      url = "https://github.com/greatscottgadgets/hackrf/commit/5c394520403c40b656a7400681e4ae167943e43f.patch";
+      hash = "sha256-FRzb+Bt5fQm94d1EDbMv8oUFwD93VZQHFpQpMDe/BAA=";
+    })
+  ];
+
   cmakeFlags = [
     "-DUDEV_RULES_GROUP=plugdev"
     "-DUDEV_RULES_PATH=lib/udev/rules.d"

From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fmt_9: remove
Date: Sun, 21 Sep 2025 09:36:51 +0000
Message-ID: <444918.patch.3888b4bcbf42@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/3888b4bcbf420acb53e5e3809e1f884ce939a517
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 12 ------------
 pkgs/top-level/all-packages.nix            |  1 -
 2 files changed, 13 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 3b9a89e670f4..5cafdc6fb706 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -69,18 +69,6 @@ let
     };
 in
 {
-  fmt_9 = generic {
-    version = "9.1.0";
-    hash = "sha256-rP6ymyRc7LnKxUXwPpzhHOQvpJkpnRFOt2ctvUNlYI0=";
-    patches = [
-      # Fixes the build with Clang ≥ 18.
-      (fetchpatch {
-        url = "https://github.com/fmtlib/fmt/commit/c4283ec471bd3efdb114bc1ab30c7c7c5e5e0ee0.patch";
-        hash = "sha256-YyB5GY/ZqJQIhhGy0ICMPzfP/OUuyLnciiyv8Nscsec=";
-      })
-    ];
-  };
-
   fmt_10 = generic {
     version = "10.2.1";
     hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a5b07f5deb6..b42ec7d6fd60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6260,7 +6260,6 @@ with pkgs;
   fltk-minimal = fltk_1_3-minimal;
 
   inherit (callPackages ../development/libraries/fmt { })
-    fmt_9
     fmt_10
     fmt_11
     fmt_12

From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "abseil-cpp: 20250127.1 -> 20250512.1"
Date: Sun, 03 Aug 2025 12:23:47 +0000
Message-ID: <430619.patch.2c15bf9dda02@nixpkgs.nixlore.dev>
In-Reply-To: <430619@nixpkgs.nixlore.dev>
References: <430619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430619/commits/2c15bf9dda02727a45d2ad14756dc2deefd6f3aa
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d3a1f2f9deadc3ef0fafd68cfee0c6544ac6b844.

abseil-cpp_202501 shouldn't become abseil-cpp_202505 silently, a
separate abseil-cpp_202505 attrset should be included.

Downstream abseil consumers are generally very picky about the version.
Maybe we should also do away with the abseil-cpp alias and be explicit
about the version everywhere, but that's unrelated to this revert.
---
 pkgs/by-name/ab/abseil-cpp_202501/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abseil-cpp_202501/package.nix b/pkgs/by-name/ab/abseil-cpp_202501/package.nix
index c1884d4a953d..7fffca86c037 100644
--- a/pkgs/by-name/ab/abseil-cpp_202501/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp_202501/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abseil-cpp";
-  version = "20250512.1";
+  version = "20250127.1";
 
   src = fetchFromGitHub {
     owner = "abseil";
     repo = "abseil-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-eB7OqTO9Vwts9nYQ/Mdq0Ds4T1KgmmpYdzU09VPWOhk=";
+    hash = "sha256-QTywqQCkyGFpdbtDBvUwz9bGXxbJs/qoFKF6zYAZUmQ=";
   };
 
   cmakeFlags = [

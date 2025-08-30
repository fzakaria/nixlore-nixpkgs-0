From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] easyloggingpp: run checks
Date: Sat, 30 Aug 2025 12:53:09 +0000
Message-ID: <438611.patch.d6cfed870429@nixpkgs.nixlore.dev>
In-Reply-To: <438611@nixpkgs.nixlore.dev>
References: <438611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438611/commits/d6cfed8704295245cf82c2592dfa71f09182bd4d
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyloggingpp/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ea/easyloggingpp/package.nix b/pkgs/by-name/ea/easyloggingpp/package.nix
index f389de9a1dc6..60863088db87 100644
--- a/pkgs/by-name/ea/easyloggingpp/package.nix
+++ b/pkgs/by-name/ea/easyloggingpp/package.nix
@@ -22,12 +22,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ gtest ];
+  nativeCheckInputs = [ gtest ];
 
-  cmakeFlags = [ (lib.cmakeBool "test" true) ];
+  cmakeFlags = [ (lib.cmakeBool "test" finalAttrs.doCheck) ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux " -pthread";
 
+  doCheck = true;
+
+  env.GTEST_FILTER =
+    # https://github.com/abumq/easyloggingpp/issues/816
+    "-CommandLineArgsTest.LoggingFlagsArg";
+
   meta = {
     description = "C++ logging library";
     homepage = "https://github.com/abumq/easyloggingpp";

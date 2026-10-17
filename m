From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] better-adb-sync: fix build
Date: Sat, 17 Oct 2026 14:01:34 +0000
Message-ID: <575273.patch.1796d5703e42@nixpkgs.nixlore.dev>
In-Reply-To: <575273@nixpkgs.nixlore.dev>
References: <575273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575273/commits/1796d5703e42f8107888f1a34cf6d404a34704df
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguments to makeWrapper are now properly escaped, so split them properly
---
 pkgs/by-name/be/better-adb-sync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
index dc0fb89a7dd6..69df6e9b4345 100644
--- a/pkgs/by-name/be/better-adb-sync/package.nix
+++ b/pkgs/by-name/be/better-adb-sync/package.nix
@@ -21,7 +21,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # The tool relies on the `adb` binary being available in the system
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ android-tools ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ android-tools ]}"
   ];
 
   pythonImportsCheck = [

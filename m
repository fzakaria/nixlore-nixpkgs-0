From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adb-enhanced: fix build
Date: Mon, 23 Mar 2026 04:34:05 +0000
Message-ID: <502398.patch.dc562c42458a@nixpkgs.nixlore.dev>
In-Reply-To: <502398@nixpkgs.nixlore.dev>
References: <502398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502398/commits/dc562c42458a225b2736879db4305b61f52e712a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-enhanced/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
index 7f4e3da88593..f308b2eecee0 100644
--- a/pkgs/development/python-modules/adb-enhanced/default.nix
+++ b/pkgs/development/python-modules/adb-enhanced/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace adbe/adb_enhanced.py \
-      --replace-fail "cmd = 'java" "cmd = '${jdk11}/bin/java"
+      --replace-fail "f\"java" "f\"${lib.getExe jdk11}"
   '';
 
   # Disable tests because they require a dedicated Android emulator

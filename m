From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inko.tests: fix build
Date: Mon, 27 Jul 2026 05:42:19 +0000
Message-ID: <546184.patch.c102b6c4f905@nixpkgs.nixlore.dev>
In-Reply-To: <546184@nixpkgs.nixlore.dev>
References: <546184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546184/commits/c102b6c4f9053b489e37606650d52a9c786e0a11
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/in/inko/test.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/inko/test.nix b/pkgs/by-name/in/inko/test.nix
index 3ed311a0f826..c57f0400e394 100644
--- a/pkgs/by-name/in/inko/test.nix
+++ b/pkgs/by-name/in/inko/test.nix
@@ -1,6 +1,7 @@
 {
   inko,
   writeText,
+  writableTmpDirAsHomeHook,
   runCommand,
   ...
 }:
@@ -39,8 +40,12 @@ let
       '';
 in
 
-runCommand "inko-test" { } ''
-  ${inko}/bin/inko run ${source} > $out
-  cat $out | grep -q Hello
-  cat $out | grep -q world
-''
+runCommand "inko-test"
+  {
+    nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+  }
+  ''
+    ${inko}/bin/inko run ${source} > $out
+    cat $out | grep -q Hello
+    cat $out | grep -q world
+  ''

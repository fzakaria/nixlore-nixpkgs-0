From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.apache_datasketches: fix build with gcc15
Date: Sat, 18 Apr 2026 05:03:00 +0000
Message-ID: <511077.patch.b8bcc0043164@nixpkgs.nixlore.dev>
In-Reply-To: <511077@nixpkgs.nixlore.dev>
References: <511077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511077/commits/b8bcc00431640ac5e750365c2285edc16e56af45
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/apache_datasketches.nix  | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
index 43884c22a13a..a95bef28817c 100644
--- a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
+++ b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
@@ -1,6 +1,7 @@
 {
   boost186,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   postgresql,
   postgresqlBuildExtension,
@@ -41,10 +42,18 @@ postgresqlBuildExtension (finalAttrs: {
   # fails to build with boost 1.87
   buildInputs = [ boost186 ];
 
-  patchPhase = ''
-    runHook prePatch
-    cp -r ../${cpp_src.name} .
-    runHook postPatch
+  patches = [
+    # https://github.com/apache/datasketches-cpp/pull/500
+    (fetchpatch {
+      url = "https://github.com/apache/datasketches-cpp/commit/639134f6e88483bd1bfca451cf09d243ade9bdd4.patch";
+      hash = "sha256-6SYKy3NycYABnUCuLUXQz+mTx4VaeWMlHnJ6aM+sNt4=";
+      stripLen = 1;
+      extraPrefix = "datasketches-cpp/";
+    })
+  ];
+
+  prePatch = ''
+    cp --no-preserve=mode -r ../${cpp_src.name} .
   '';
 
   enableUpdateScript = false;

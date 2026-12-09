From: "Alvaro Viejo" <alvaro.viejo@yoquec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smithy-language-server: enables tests
Date: Wed, 09 Dec 2026 01:50:56 +0000
Message-ID: <599664.patch.dc088445268d@nixpkgs.nixlore.dev>
In-Reply-To: <599664@nixpkgs.nixlore.dev>
References: <599664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599664/commits/dc088445268de9f8a46911941fa9b5dfae962183
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sm/smithy-language-server/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
index 528ebd0a3632..2eadb7e96f00 100644
--- a/pkgs/by-name/sm/smithy-language-server/package.nix
+++ b/pkgs/by-name/sm/smithy-language-server/package.nix
@@ -28,9 +28,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   gradleBuildTask = "installDist";
 
-  # NOTE: in 0.9.0, test ProjectLoaderTest.loadsProjectWithMavenDep() is failing.
-  # Once the test is fixed, checking should be re-enabled.
-  # doCheck = true;
+  # `ProjectLoaderTest.loadsProjectWithMavenDep() resolves dependencies from
+  # Maven Central at test time, which is impossible in the build sandbox.
+  postPatch = ''
+    substituteInPlace src/test/java/software/amazon/smithy/lsp/project/ProjectLoaderTest.java \
+      --replace-fail \
+        "public void loadsProjectWithMavenDep()" \
+        "@org.junit.jupiter.api.Disabled(\"requires network access\") public void loadsProjectWithMavenDep()"
+  '';
+  doCheck = true;
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;

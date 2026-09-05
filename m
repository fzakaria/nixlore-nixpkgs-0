From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript_5: rename from typescript, add alias
Date: Sat, 05 Sep 2026 20:04:36 +0000
Message-ID: <560311.patch.22c20f9747c4@nixpkgs.nixlore.dev>
In-Reply-To: <560311@nixpkgs.nixlore.dev>
References: <560311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560311/commits/22c20f9747c4b2534015f4d216ff86348adbd005
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-dprint-dstBundler.patch           | 15 ------
 pkgs/by-name/ty/typescript/package.nix        | 48 -------------------
 .../disable-dprint-dstBundler.patch           | 15 ++++++
 pkgs/by-name/ty/typescript_5/package.nix      | 42 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 59 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch
 delete mode 100644 pkgs/by-name/ty/typescript/package.nix
 create mode 100644 pkgs/by-name/ty/typescript_5/disable-dprint-dstBundler.patch
 create mode 100644 pkgs/by-name/ty/typescript_5/package.nix

diff --git a/pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch b/pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch
deleted file mode 100644
index 95ccf411a93e..000000000000
--- a/pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Disable dprint on dstBundler
-
-dprint fails on sandbox, because it requires internet access to install its
-plugins.
-
---- a/scripts/dtsBundler.mjs
-+++ b/scripts/dtsBundler.mjs
-@@ -430,5 +430,5 @@
-     return result.replace(/\r\n/g, "\n");
- }
- 
--fs.writeFileSync(output, dprint(publicContents));
--fs.writeFileSync(internalOutput, dprint(internalContents));
-+fs.writeFileSync(output, publicContents);
-+fs.writeFileSync(internalOutput, internalContents);
diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
deleted file mode 100644
index d7083e498969..000000000000
--- a/pkgs/by-name/ty/typescript/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "typescript";
-  version = "5.9.3";
-
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "TypeScript";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-OVsvlHtYZhoCtTxdZO6mhVPpIICWEt1Q92Jqrf95jyM=";
-  };
-
-  patches = [
-    ./disable-dprint-dstBundler.patch
-  ];
-
-  npmDepsHash = "sha256-4ft5168ru+aGPvZAxASQ4wkjtfNG2e0sNhJTedbiKQA=";
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/tsc";
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex=^v([\\d.]+)$"
-      ];
-    };
-  };
-
-  meta = {
-    description = "Superset of JavaScript that compiles to clean JavaScript output";
-    homepage = "https://www.typescriptlang.org/";
-    changelog = "https://github.com/microsoft/TypeScript/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "tsc";
-  };
-})
diff --git a/pkgs/by-name/ty/typescript_5/disable-dprint-dstBundler.patch b/pkgs/by-name/ty/typescript_5/disable-dprint-dstBundler.patch
new file mode 100644
index 000000000000..95ccf411a93e
--- /dev/null
+++ b/pkgs/by-name/ty/typescript_5/disable-dprint-dstBundler.patch
@@ -0,0 +1,15 @@
+Disable dprint on dstBundler
+
+dprint fails on sandbox, because it requires internet access to install its
+plugins.
+
+--- a/scripts/dtsBundler.mjs
++++ b/scripts/dtsBundler.mjs
+@@ -430,5 +430,5 @@
+     return result.replace(/\r\n/g, "\n");
+ }
+ 
+-fs.writeFileSync(output, dprint(publicContents));
+-fs.writeFileSync(internalOutput, dprint(internalContents));
++fs.writeFileSync(output, publicContents);
++fs.writeFileSync(internalOutput, internalContents);
diff --git a/pkgs/by-name/ty/typescript_5/package.nix b/pkgs/by-name/ty/typescript_5/package.nix
new file mode 100644
index 000000000000..123e1bfd42a1
--- /dev/null
+++ b/pkgs/by-name/ty/typescript_5/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "typescript";
+  version = "5.9.3";
+
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "TypeScript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OVsvlHtYZhoCtTxdZO6mhVPpIICWEt1Q92Jqrf95jyM=";
+  };
+
+  patches = [
+    ./disable-dprint-dstBundler.patch
+  ];
+
+  npmDepsHash = "sha256-4ft5168ru+aGPvZAxASQ4wkjtfNG2e0sNhJTedbiKQA=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/tsc";
+
+  meta = {
+    description = "Superset of JavaScript that compiles to clean JavaScript output";
+    homepage = "https://www.typescriptlang.org/";
+    changelog = "https://github.com/microsoft/TypeScript/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "tsc";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f654c50e5ced..414baf6121ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9295,6 +9295,8 @@ with pkgs;
     callPackage ../applications/networking/instant-messengers/linphone { }
   );
 
+  typescript = typescript_5;
+
   buildTypstPackage = callPackage ../build-support/build-typst-package.nix { };
 
   typstPackages = recurseIntoAttrs typst.packages;

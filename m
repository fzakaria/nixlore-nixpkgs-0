From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sloc: repackage using buildNpmPackage
Date: Fri, 28 Nov 2025 23:52:37 +0000
Message-ID: <466101.patch.7de00d157b7f@nixpkgs.nixlore.dev>
In-Reply-To: <466101@nixpkgs.nixlore.dev>
References: <466101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466101/commits/7de00d157b7f2de5af4af217725a84e7401381ee
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sloc/package.nix              | 69 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 26 -------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 70 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/sl/sloc/package.nix

diff --git a/pkgs/by-name/sl/sloc/package.nix b/pkgs/by-name/sl/sloc/package.nix
new file mode 100644
index 000000000000..674618d49259
--- /dev/null
+++ b/pkgs/by-name/sl/sloc/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchurl,
+  testers,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "sloc";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "flosse";
+    repo = "sloc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-YDrJn/NSXa1LcFK1bxVQF5Qp/Ru38JTszZUMBiK3PPI=";
+  };
+
+  npmDepsHash = "sha256-cFUWwmsYy75qAfhkY6tc4Hxwjo8WJcC5urQC22UnnVU=";
+
+  postPatch =
+    let
+      lockfile = fetchurl {
+        url = "https://raw.githubusercontent.com/flosse/sloc/e26044011821c4e170859362f2de657d64118711/package-lock.json";
+        hash = "sha256-yWVErql5SWOSbbw2DZUlXBJp7zqZngkc8uAC5ZfnjX0=";
+      };
+    in
+    ''
+      if [ -e ./package-lock.json ]; then
+        echo "Remove postPatch!"
+        exit 1
+      else
+        cp ${lockfile} ./package-lock.json
+      fi
+    '';
+
+  npmBuildScript = "prepublish";
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    npm test
+
+    runHook postCheck
+  '';
+
+  passthru = {
+    tests = {
+      wrapped = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simple tool to count SLOC (source lines of code)";
+    homepage = "https://github.com/flosse/sloc";
+    changelog = "https://github.com/flosse/sloc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomodachi94 ];
+    mainProgram = "sloc";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 18898a87dadc..4adc8777608b 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -303,6 +303,7 @@ mapAliases {
   inherit (pkgs) serve; # added 2025-08-27
   inherit (pkgs) serverless; # Added 2023-11-29
   shout = throw "shout was removed because it was deprecated upstream in favor of thelounge."; # Added 2024-10-19
+  inherit (pkgs) sloc; # Added 2025-11-28
   smartdc = throw "'smartdc' was removed because it was unmaintained upstream"; # Added 2025-11-14
   inherit (pkgs) snyk; # Added 2023-08-30
   "socket.io" = throw "socket.io was removed because it provides no executable"; # added 2025-03-23
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 33960a75c2a9..a2e265514692 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -30,7 +30,6 @@
 , "purs-tidy"
 , "sass"
 , "semver"
-, "sloc"
 , "vega-cli"
 , "vercel"
 , "wavedrom-cli"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index eacdbaf1633d..f00f8ff18403 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -22834,32 +22834,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  sloc = nodeEnv.buildNodePackage {
-    name = "sloc";
-    packageName = "sloc";
-    version = "0.3.2";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/sloc/-/sloc-0.3.2.tgz";
-      sha512 = "tnB+gi6TiFpt3qmCGfaV+78dfKwLiH5HRohkW+PnJYHNAcEdk408uxWG+F/3pu4w1eyCO2NC5CpZKuiyMac5GQ==";
-    };
-    dependencies = [
-      sources."async-3.2.6"
-      sources."cli-table-0.3.11"
-      sources."colors-1.0.3"
-      sources."commander-11.1.0"
-      sources."picomatch-2.3.1"
-      sources."readdirp-3.6.0"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "sloc is a simple tool to count SLOC (source lines of code)";
-      homepage = "https://github.com/flosse/sloc#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   vega-cli = nodeEnv.buildNodePackage {
     name = "vega-cli";
     packageName = "vega-cli";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 594372aac537..caad498e1ff2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6712,8 +6712,6 @@ with pkgs;
   # pandoc takes long to build and documentation isn't needed for just running the cli
   shellcheck-minimal = haskell.lib.compose.justStaticExecutables shellcheck.unwrapped;
 
-  sloc = nodePackages.sloc;
-
   speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
 
   splint = callPackage ../development/tools/analysis/splint {

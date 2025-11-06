From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-gamecube-loader: init at 0-unstable
Date: Thu, 06 Nov 2025 09:02:34 +0000
Message-ID: <459082.patch.561613275414@nixpkgs.nixlore.dev>
In-Reply-To: <459082@nixpkgs.nixlore.dev>
References: <459082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459082/commits/56161327541451949a94df095429882520d39fde
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/extensions.nix     |  2 +
 .../ghidra-gamecube-loader/default.nix        | 54 +++++++++++++++++++
 .../ghidra-gamecube-loader/deps.json          | 10 ++++
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
 create mode 100644 pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/deps.json

diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
index 459977a4ba91..18b904ed3a0f 100644
--- a/pkgs/tools/security/ghidra/extensions.nix
+++ b/pkgs/tools/security/ghidra/extensions.nix
@@ -19,6 +19,8 @@ lib.makeScope newScope (self: {
 
   ghidra-firmware-utils = self.callPackage ./extensions/ghidra-firmware-utils { };
 
+  ghidra-gamecube-loader = self.callPackage ./extensions/ghidra-gamecube-loader { };
+
   ghidra-golanganalyzerextension = self.callPackage ./extensions/ghidra-golanganalyzerextension { };
 
   ghidraninja-ghidra-scripts = self.callPackage ./extensions/ghidraninja-ghidra-scripts { };
diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
new file mode 100644
index 000000000000..fa13e56ac7c7
--- /dev/null
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  gradle,
+  ghidra,
+  buildGhidraExtension,
+}:
+buildGhidraExtension (finalAttrs: {
+  pname = "ghidra-gamecube-loader";
+  version = "0-unstable";
+
+  src = fetchFromGitHub {
+    owner = "Cuyler36";
+    repo = "Ghidra-GameCube-Loader";
+    rev = "0ff5e888526cd8cbc03660445c0dcd1105c8883a";
+    hash = "sha256-kwgm3xf1VLm6N4icY2LHsL01mxqqR5djUd/Bw2hkFTg=";
+  };
+
+  postPatch = ''
+    substituteInPlace build.gradle \
+      --replace-fail \
+        '-''${getGitHash()}' \
+        '-${builtins.substring 0 8 finalAttrs.src.rev}'
+    substituteInPlace data/buildLanguage.xml \
+        --replace-fail \
+        'file="../.antProperties.xml" optional="false"' \
+        'file="../.antProperties.xml" optional="true"'
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    pushd data
+    touch sleighArgs.txt
+    ant -f buildLanguage.xml -Dghidra.install.dir=${ghidra}/lib/ghidra sleighCompile
+    popd
+
+    runHook postConfigure
+  '';
+
+  mitmCache = gradle.fetchDeps {
+    pkg = finalAttrs.finalPackage;
+    data = ./deps.json;
+  };
+
+  meta = {
+    description = "A Nintendo GameCube binary loader for Ghidra";
+    homepage = "https://github.com/Cuyler36/Ghidra-GameCube-Loader";
+    downloadPage = "https://github.com/Cuyler36/Ghidra-GameCube-Loader/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jchw ];
+  };
+})
diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/deps.json b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/deps.json
new file mode 100644
index 000000000000..45f82c717c44
--- /dev/null
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/deps.json
@@ -0,0 +1,10 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://repo.maven.apache.org": {
+  "maven2/org/lz4#lz4-java/1.5.1": {
+   "jar": "sha256-JqVYBaKrcd7omY9iu6qtCtxxhSfs+PMiRG6IKGgZ9PM=",
+   "pom": "sha256-R8IrXQlK3hM6FO/S3j5tMLMmF5K1I3RIJs5o1YYE2NM="
+  }
+ }
+}

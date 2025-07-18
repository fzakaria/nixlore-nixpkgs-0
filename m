From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] temurin-jfx-bin-{17,21,25}: init
Date: Fri, 18 Jul 2025 02:52:42 +0000
Message-ID: <426266.patch.b9d576825912@nixpkgs.nixlore.dev>
In-Reply-To: <426266@nixpkgs.nixlore.dev>
References: <426266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426266/commits/b9d5768259120e04e9e6c3a9ab157ed743843958
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjfx/package.nix         |  3 ++
 pkgs/by-name/te/temurin-jfx-bin/package.nix | 57 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             | 12 +++++
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/te/temurin-jfx-bin/package.nix

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 05c6227d4558..b49de52b3bb8 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -139,6 +139,9 @@ stdenv.mkDerivation {
     '';
 
   preBuild = ''
+    # two seconds after the default
+    # Error: --date 1980-01-01T00:00:00Z is out of the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z
+    export SOURCE_DATE_EPOCH=315532802
     export NUMBER_OF_PROCESSORS=$NIX_BUILD_CORES
     export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
   '';
diff --git a/pkgs/by-name/te/temurin-jfx-bin/package.nix b/pkgs/by-name/te/temurin-jfx-bin/package.nix
new file mode 100644
index 000000000000..c989a4096d79
--- /dev/null
+++ b/pkgs/by-name/te/temurin-jfx-bin/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  temurin-bin,
+  openjfx,
+
+  autoPatchelfHook,
+}:
+stdenv.mkDerivation {
+  pname = "temurin-jfx-bin";
+  inherit (temurin-bin) version;
+
+  dontUnpack = true;
+
+  buildInputs = [ temurin-bin ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    jfxDir="${openjfx}/jmods"
+    jdkDir="${temurin-bin}/jmods"
+    jmods="$(find "$jdkDir" "$jfxDir" -maxdepth 1 -type f -printf '%f\n' | sed 's/\.jmod$//' | tr '\n' ',')"
+
+    jlink \
+      --module-path "$jdkDir":"$jfxDir" \
+      --add-modules "$jmods" \
+      --output $out
+
+    mkdir -p $out/jmods
+    cp -r "$jfxDir"/* "$jdkDir"/* $out/jmods
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    [ "$($out/bin/jshell -s \
+      <<< 'import javafx.application.*;' 2>&1 \
+      | grep -Eic 'error|does not exist')" == 0 ]
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Temurin with JavaFX support patched in";
+    license = with lib.licenses; [
+      gpl2
+      classpathException20
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode # prebuilt java binaries
+      binaryBytecode # linked classes
+      fromSource # openjfx code
+    ];
+    # No jmods available since JEP 493
+    broken = lib.versionAtLeast temurin-bin.version "24";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..b789347341e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4413,15 +4413,27 @@ with pkgs;
   ### DEVELOPMENT / COMPILERS
   temurin-bin-25 = javaPackages.compiler.temurin-bin.jdk-25;
   temurin-jre-bin-25 = javaPackages.compiler.temurin-bin.jre-25;
+  temurin-jfx-bin-25 = temurin-jfx-bin.override {
+    temurin-bin = temurin-bin-25;
+    openjfx = openjfx25;
+  };
 
   temurin-bin-23 = javaPackages.compiler.temurin-bin.jdk-23;
   temurin-jre-bin-23 = javaPackages.compiler.temurin-bin.jre-23;
 
   temurin-bin-21 = javaPackages.compiler.temurin-bin.jdk-21;
   temurin-jre-bin-21 = javaPackages.compiler.temurin-bin.jre-21;
+  temurin-jfx-bin-21 = temurin-jfx-bin.override {
+    temurin-bin = temurin-bin-21;
+    openjfx = openjfx21;
+  };
 
   temurin-bin-17 = javaPackages.compiler.temurin-bin.jdk-17;
   temurin-jre-bin-17 = javaPackages.compiler.temurin-bin.jre-17;
+  temurin-jfx-bin-17 = temurin-jfx-bin.override {
+    temurin-bin = temurin-bin-17;
+    openjfx = openjfx17;
+  };
 
   temurin-bin-11 = javaPackages.compiler.temurin-bin.jdk-11;
   temurin-jre-bin-11 = javaPackages.compiler.temurin-bin.jre-11;

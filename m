From: "XlNTARO" <dmitrolutianskiy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vnu: rename from validator-nu
Date: Fri, 22 May 2026 21:39:08 +0000
Message-ID: <523158.patch.880734838dff@nixpkgs.nixlore.dev>
In-Reply-To: <523158@nixpkgs.nixlore.dev>
References: <523158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523158/commits/880734838dff8316fe8919832c22c5de564d77fa
X-GitHub-Login: Xlntaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #522212
---
 pkgs/by-name/va/vnu/package.nix | 116 -------------------------------
 pkgs/by-name/vn/vnu/package.nix | 119 ++++++++++++++++++++++++++++++++
 2 files changed, 119 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/by-name/va/vnu/package.nix
 create mode 100644 pkgs/by-name/vn/vnu/package.nix

diff --git a/pkgs/by-name/va/vnu/package.nix b/pkgs/by-name/va/vnu/package.nix
deleted file mode 100644
index 51b068ad587a..000000000000
--- a/pkgs/by-name/va/vnu/package.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  ant,
-  cacert,
-  fetchFromGitHub,
-  git,
-  installShellFiles,
-  jdk_headless,
-  jre_headless,
-  makeWrapper,
-  pandoc,
-  python3,
-  stdenvNoCC,
-  lib,
-  testers,
-}:
-
-let
-  pname = "vnu";
-  version = "25.12.12";
-
-  src = fetchFromGitHub {
-    owner = "validator";
-    repo = "validator";
-    rev = "7ed7f67468f7f61975dcc78891ea462fce578828";
-    hash = "sha256-cdDmhRyXIdoNWhP4oqu7vRb5abuNXRqvt4P4Dzq48xY=";
-  };
-
-  deps = stdenvNoCC.mkDerivation {
-    pname = "${pname}-deps";
-    inherit version src;
-
-    nativeBuildInputs = [
-      ant
-      cacert
-      jdk_headless
-      python3
-    ];
-
-    postPatch = ''
-      substituteInPlace build/build.xml \
-        --replace-fail \
-        'src="https://html.spec.whatwg.org/"' \
-        'src="https://html.spec.whatwg.org/commit-snapshots/0aa021ab4f21a6550f1591a9cc98449aaea9eefa/"'
-    '';
-
-    buildPhase = ''
-      python checker.py dldeps
-    '';
-
-    installPhase = ''
-      mkdir "$out" "$out/build"
-      mv dependencies extras "$out"
-      mv build/html5spec "$out/build"
-    '';
-
-    outputHashMode = "recursive";
-    outputHash = "sha256-8cMoLeOnKNqisezkVS2UeVW11gtkGmhvQWrbSVuqbb8=";
-  };
-
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit pname version src;
-
-  nativeBuildInputs = [
-    ant
-    installShellFiles
-    jdk_headless
-    makeWrapper
-    pandoc
-    python3
-  ];
-
-  postPatch = ''
-    substituteInPlace build/build.py --replace-fail \
-      'validatorVersion = "%s.%s.%s" % (year, month, day)' \
-      'validatorVersion = "${finalAttrs.version}"'
-  '';
-
-  buildPhase = ''
-    ln -s '${deps}/dependencies' '${deps}/extras' .
-    ln -s '${deps}/build/html5spec' build/
-    JAVA_HOME='${jdk_headless}' python checker.py --offline build
-    make -C docs VNU_VERSION='${finalAttrs.version}' DATE='date -d @$(SOURCE_DATE_EPOCH)'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/bin" "$out/share/java"
-    mv build/dist/vnu.jar "$out/share/java/"
-    installManPage docs/*.1
-    makeWrapper "${jre_headless}/bin/java" "$out/bin/vnu" \
-      --add-flags "-jar '$out/share/java/vnu.jar'"
-
-    runHook postInstall
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Helps you catch problems in your HTML/CSS/SVG";
-    homepage = "https://validator.github.io/validator/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      andersk
-    ];
-    mainProgram = "vnu";
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      fromSource
-    ];
-  };
-})
diff --git a/pkgs/by-name/vn/vnu/package.nix b/pkgs/by-name/vn/vnu/package.nix
new file mode 100644
index 000000000000..6d89ebb6b5ed
--- /dev/null
+++ b/pkgs/by-name/vn/vnu/package.nix
@@ -0,0 +1,119 @@
+{
+  ant,
+  cacert,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  jdk_headless,
+  jre_headless,
+  makeWrapper,
+  pandoc,
+  python3,
+  stdenvNoCC,
+  lib,
+  testers,
+}:
+
+let
+  pname = "vnu";
+  version = "25.12.12";
+
+  src = fetchFromGitHub {
+    owner = "validator";
+    repo = "validator";
+    rev = "7ed7f67468f7f61975dcc78891ea462fce578828";
+    hash = "sha256-cdDmhRyXIdoNWhP4oqu7vRb5abuNXRqvt4P4Dzq48xY=";
+  };
+
+  deps = stdenvNoCC.mkDerivation {
+    pname = "${pname}-deps";
+    inherit version src;
+
+    nativeBuildInputs = [
+      ant
+      cacert
+      jdk_headless
+      python3
+    ];
+
+    postPatch = ''
+      substituteInPlace build/build.xml \
+        --replace-fail \
+        'src="https://html.spec.whatwg.org/"' \
+        'src="https://html.spec.whatwg.org/commit-snapshots/0aa021ab4f21a6550f1591a9cc98449aaea9eefa/"'
+    '';
+
+    buildPhase = ''
+      python checker.py dldeps
+    '';
+
+    installPhase = ''
+      mkdir "$out" "$out/build"
+      mv dependencies extras "$out"
+      mv build/html5spec "$out/build"
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-8cMoLeOnKNqisezkVS2UeVW11gtkGmhvQWrbSVuqbb8=";
+  };
+
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    ant
+    installShellFiles
+    jdk_headless
+    makeWrapper
+    pandoc
+    python3
+  ];
+
+  postPatch = ''
+    substituteInPlace build/build.py --replace-fail \
+      'validatorVersion = "%s.%s.%s" % (year, month, day)' \
+      'validatorVersion = "${finalAttrs.version}"'
+  '';
+
+  buildPhase = ''
+    ln -s '${deps}/dependencies' '${deps}/extras' .
+    ln -s '${deps}/build/html5spec' build/
+    JAVA_HOME='${jdk_headless}' python checker.py --offline build
+    make -C docs VNU_VERSION='${finalAttrs.version}' DATE='date -d @$(SOURCE_DATE_EPOCH)'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin" "$out/share/java"
+    mv build/dist/vnu.jar "$out/share/java/"
+    installManPage docs/*.1
+    makeWrapper "${jre_headless}/bin/java" "$out/bin/vnu" \
+      --add-flags "-jar '$out/share/java/vnu.jar'"
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Helps you catch problems in your HTML/CSS/SVG";
+    homepage = "https://validator.github.io/validator/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      andersk
+    ];
+    mainProgram = "vnu";
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      fromSource
+    ];
+  };
+})

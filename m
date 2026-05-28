From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openems-backend: init at 2026.5.0
Date: Thu, 28 May 2026 17:43:01 +0000
Message-ID: <525265.patch.ee8ab88c97c2@nixpkgs.nixlore.dev>
In-Reply-To: <525265@nixpkgs.nixlore.dev>
References: <525265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525265/commits/ee8ab88c97c2ef5d4a86c9378ea0ade60fffd5e3
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openems-backend/package.nix | 60 +++++++++++++++++++++
 pkgs/by-name/op/openems-edge/deps.json      |  2 +-
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/op/openems-backend/package.nix

diff --git a/pkgs/by-name/op/openems-backend/package.nix b/pkgs/by-name/op/openems-backend/package.nix
new file mode 100644
index 000000000000..6d74411d93c1
--- /dev/null
+++ b/pkgs/by-name/op/openems-backend/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  gradle_9,
+  jre,
+  makeWrapper,
+  openems-edge,
+  writableTmpDirAsHomeHook,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "openems-backend";
+
+  inherit (openems-edge)
+    src
+    version
+    mitmCache
+    ;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [
+    gradle_9
+    makeWrapper
+    writableTmpDirAsHomeHook
+  ];
+
+  gradleBuildTask = "buildBackend";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 build/openems-backend.jar -t $out/share/openems-backend
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe jre} $out/bin/openems-backend \
+      --add-flags "\$JAVA_OPTS" \
+      --add-flags "-jar $out/share/openems-backend/openems-backend.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open energy management system (backend)";
+    longDescription = "Connects decentralized openems-edge systems and provides aggregation, monitoring and control)";
+    license = lib.licenses.epl20;
+    homepage = "https://openems.io/";
+    changelog = "https://github.com/openems/openems/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ mrcjkb ];
+    mainProgram = "openems-backend";
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # mitm cache
+    ];
+  };
+
+})
diff --git a/pkgs/by-name/op/openems-edge/deps.json b/pkgs/by-name/op/openems-edge/deps.json
index 8c770add4809..1e1203db39cd 100644
--- a/pkgs/by-name/op/openems-edge/deps.json
+++ b/pkgs/by-name/op/openems-edge/deps.json
@@ -2749,6 +2749,7 @@
    "pom": "sha256-aBLcCCXOg/qwuFh4Dxyjr+SkXYT2ETT04HusakgmkT8="
   },
   "org/bouncycastle#bcprov-jdk15on/1.65": {
+   "jar": "sha256-54+W61kGbJTJT7LWteuA9S/qxvX5d2iYY0+K3exuITc=",
    "pom": "sha256-niMbZunXFLzaKR5qenJd5O9k+lHw3kexFUwfeZgSDiY="
   },
   "org/bouncycastle#bcprov-jdk18on/1.83": {
@@ -4095,7 +4096,6 @@
    "pom": "sha256-ep5ydsHTU9KyAUu07iBEbvAWqZ5y2be3rDs4DL0MNoU="
   },
   "org/slf4j#slf4j-api/1.8.0-beta4": {
-   "jar": "sha256-YCtxIynIS0qDxARk9P39D+QjjFPvOXE5qGcGRznb9OA=",
    "pom": "sha256-+DFtKKzyUrIbHp6O7ZqEwq+9yOBA9p06ELq4E9PYWoU="
   },
   "org/slf4j#slf4j-api/2.0.17": {

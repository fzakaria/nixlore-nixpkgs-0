From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nob: init at 3.10.0
Date: Sat, 31 Oct 2026 16:15:15 +0000
Message-ID: <581463.patch.014a4aa50c47@nixpkgs.nixlore.dev>
In-Reply-To: <581463@nixpkgs.nixlore.dev>
References: <581463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581463/commits/014a4aa50c47b8fb59e7aca97b16fd34065871e3
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nob/package.nix   | 41 +++++++++++++++++++++++++++++++
 pkgs/by-name/no/nob/setup-hook.sh | 35 ++++++++++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/no/nob/package.nix
 create mode 100644 pkgs/by-name/no/nob/setup-hook.sh

diff --git a/pkgs/by-name/no/nob/package.nix b/pkgs/by-name/no/nob/package.nix
new file mode 100644
index 000000000000..28cba87437ee
--- /dev/null
+++ b/pkgs/by-name/no/nob/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nob";
+  version = "3.10.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tsoding";
+    repo = "nob.h";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zWSlvnB/Iavkmd+JJHTmcFGNJkeFesNLb1T7OCW2IbU=";
+  };
+
+  setupHook = ./setup-hook.sh;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 nob.h $out/include/nob.h
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Header-only C library for writing build systems in C";
+    homepage = "https://github.com/tsoding/nob.h";
+    changelog = "https://github.com/tsoding/nob.h/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      unlicense
+    ];
+    maintainers = with lib.maintainers; [ evanwporter ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/no/nob/setup-hook.sh b/pkgs/by-name/no/nob/setup-hook.sh
new file mode 100644
index 000000000000..7479a398813f
--- /dev/null
+++ b/pkgs/by-name/no/nob/setup-hook.sh
@@ -0,0 +1,35 @@
+nobConfigurePhase() {
+    runHook preConfigure
+
+    cc nob.c -o nob
+
+    runHook postConfigure
+}
+
+nobBuildPhase() {
+    runHook preBuild
+
+    ./nob
+
+    runHook postBuild
+}
+
+nobInstallPhase() {
+    runHook preInstall
+
+    ./nob install
+
+    runHook postInstall
+}
+
+if [ -z "${configurePhase}" ]; then
+    configurePhase=nobConfigurePhase
+fi
+
+if [ -z "${buildPhase}" ]; then
+    buildPhase=nobBuildPhase
+fi
+
+if [ -z "${installPhase}" ]; then
+    installPhase=nobInstallPhase
+fi

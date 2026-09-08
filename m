From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] oneuptime-kubernetes-log-tailer: init at 14.0.28
Date: Tue, 08 Sep 2026 14:27:37 +0000
Message-ID: <561283.patch.d8ebe1f3016b@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/d8ebe1f3016bc7e775b36f82eef106652db3996e
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix

diff --git a/pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix b/pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix
new file mode 100644
index 000000000000..092f86c49209
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-kubernetes-log-tailer/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  nodejs_26,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-kubernetes-log-tailer";
+  version = "14.0.28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-WeW9HxGNyR+Zh6M6e2lPgwHqHAjovxDROVsvYyEiY+s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/agents/KubernetesLogTailer";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-gGpaghhRiTSG9vlBGjANDf52FzdU8SUnd7phPX4Mg/M=";
+
+  npmBuildScript = "compile";
+
+  # Prevent inclusion of dev deps since we override installPhase
+  npmFlags = [ "--omit=dev" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase =
+    let
+      libDir = "$out/lib/oneuptime-kubernetes-log-tailer";
+    in
+    ''
+      runHook preInstall
+
+      install -d ${libDir}
+      cp -a build/dist node_modules ${libDir}/
+
+      makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime-kubernetes-log-tailer \
+        --add-flags ${libDir}/dist/Index.js
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent that forwards Kubernetes pod logs to OneUptime via OTLP";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-kubernetes-log-tailer";
+    platforms = lib.platforms.linux;
+  };
+})

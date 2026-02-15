From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumqttd: init at 0.20.0
Date: Sun, 15 Feb 2026 11:08:47 +0000
Message-ID: <490629.patch.b39f2cfa3f62@nixpkgs.nixlore.dev>
In-Reply-To: <490629@nixpkgs.nixlore.dev>
References: <490629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490629/commits/b39f2cfa3f62560a1a13337310a7b705d4c5f426
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5579d4487dcc08c88381dd51c012e81a20a48fc2)
---
 pkgs/by-name/ru/rumqttd/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ru/rumqttd/package.nix

diff --git a/pkgs/by-name/ru/rumqttd/package.nix b/pkgs/by-name/ru/rumqttd/package.nix
new file mode 100644
index 000000000000..e426d9139c0e
--- /dev/null
+++ b/pkgs/by-name/ru/rumqttd/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rumqttd";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "bytebeamio";
+    repo = "rumqtt";
+    tag = "rumqttd-${finalAttrs.version}";
+    hash = "sha256-WFhVSFAp5ZIqranLpU86L7keQaReEUXxxGhvikF+TBw=";
+  };
+  cargoHash = "sha256-UP1uhG+Ow/jN/B8i//vujP7vpoQ5PjYGCrXs0b1bym4=";
+
+  buildAndTestSubdir = "rumqttd";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^rumqttd\\-(.+)$" ];
+  };
+
+  meta = {
+    description = "High performance MQTT broker";
+    homepage = "https://rumqtt.bytebeam.io/";
+    changelog = "https://github.com/bytebeamio/rumqtt/releases/tag/rumqttd-${finalAttrs.version}";
+    mainProgram = "rumqttd";
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+  };
+})

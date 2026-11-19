From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] edgepad: init at 0.4.0
Date: Thu, 19 Nov 2026 16:18:56 +0000
Message-ID: <590512.patch.20f1c2afa51a@nixpkgs.nixlore.dev>
In-Reply-To: <590512@nixpkgs.nixlore.dev>
References: <590512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590512/commits/20f1c2afa51a4f9d5be20475c8b1af6aa90a5750
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edgepad/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ed/edgepad/package.nix

diff --git a/pkgs/by-name/ed/edgepad/package.nix b/pkgs/by-name/ed/edgepad/package.nix
new file mode 100644
index 000000000000..a3a086a9ba3c
--- /dev/null
+++ b/pkgs/by-name/ed/edgepad/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "edgepad";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "assembledev";
+    repo = "edgepad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iH6IQqsn9SQRa/dmDUfJ78K23qNYBQjwY5oq/4QVgIc=";
+  };
+
+  cargoHash = "sha256-Osu8yIzTa63xZsTU9E5ASnEpSJcCSra4Q59Pe9EpU3c=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Touchpad edge gestures and sliders for Linux";
+    homepage = "https://github.com/assembledev/edgepad";
+    changelog = "https://github.com/assembledev/edgepad/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = [ lib.maintainers.assembledev ];
+    platforms = lib.platforms.linux;
+    mainProgram = "edgepad";
+  };
+})

From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vy: init at 0.1.0
Date: Sun, 25 Oct 2026 18:06:24 +0000
Message-ID: <578927.patch.8f6d3ee1d5c4@nixpkgs.nixlore.dev>
In-Reply-To: <578927@nixpkgs.nixlore.dev>
References: <578927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578927/commits/8f6d3ee1d5c4f9d98ac994dd41eeb29571bcd8c2
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/vy/vy/package.nix | 37 ++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/vy/vy/package.nix

diff --git a/pkgs/by-name/vy/vy/package.nix b/pkgs/by-name/vy/vy/package.nix
new file mode 100644
index 000000000000..a5b893ffc421
--- /dev/null
+++ b/pkgs/by-name/vy/vy/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vy";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ynqa";
+    repo = "vy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sobAAhE8x4yAQNxbYxkrKQ6WcvFq2KENjkknctwyUAs=";
+  };
+
+  cargoHash = "sha256-z1GNcgEtTi831oeJgJNlhuWTgdu3gZid82dH/cMQCuA=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Explore and query JSON and YAML, right in your terminal";
+    homepage = "https://vy.ynqa.dev";
+    changelog = "https://github.com/ynqa/vy/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ManUtopiK ];
+    mainProgram = "vy";
+  };
+})

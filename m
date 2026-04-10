From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] giff: init at 1.1.0
Date: Fri, 10 Apr 2026 15:15:33 +0000
Message-ID: <508644.patch.7b64be3da2a1@nixpkgs.nixlore.dev>
In-Reply-To: <508644@nixpkgs.nixlore.dev>
References: <508644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508644/commits/7b64be3da2a138e63034d555ce2c9c7efdc14b0e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/giff/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gi/giff/package.nix

diff --git a/pkgs/by-name/gi/giff/package.nix b/pkgs/by-name/gi/giff/package.nix
new file mode 100644
index 000000000000..d81386a306b4
--- /dev/null
+++ b/pkgs/by-name/gi/giff/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "giff";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "giff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oBZp0+tAYuAcj5vNXs2phW85Y+67WnH2CJiZ7cNpWpE=";
+  };
+
+  cargoHash = "sha256-IjXdWp5LdxIxfj2NL1EdxGh29L8Q/ExqX8yNHFStT1M=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based Git diff viewer with interactive rebase capabilities";
+    homepage = "https://github.com/bahdotsh/giff";
+    changelog = "https://github.com/bahdotsh/giff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "giff";
+  };
+})

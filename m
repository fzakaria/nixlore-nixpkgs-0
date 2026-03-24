From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaytreesave: init at 0.4.0
Date: Tue, 24 Mar 2026 06:55:30 +0000
Message-ID: <502949.patch.b9e8d5cf65ec@nixpkgs.nixlore.dev>
In-Reply-To: <502949@nixpkgs.nixlore.dev>
References: <502949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502949/commits/b9e8d5cf65ec6fff82822e201de41115263bb3e9
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fabienjuif/swaytreesave/releases/tag/v0.4.0
---
 pkgs/by-name/sw/swaytreesave/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sw/swaytreesave/package.nix

diff --git a/pkgs/by-name/sw/swaytreesave/package.nix b/pkgs/by-name/sw/swaytreesave/package.nix
new file mode 100644
index 000000000000..2ff1ad652253
--- /dev/null
+++ b/pkgs/by-name/sw/swaytreesave/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  versionCheckHook,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swaytreesave";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fabienjuif";
+    repo = "swaytreesave";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aAJBbauOiFERABF13hMhxyvRBzcx5c1F+vbm/U+JS8o=";
+  };
+
+  cargoHash = "sha256-5nI7YJyCu7kZTa+Gsp0LCQXNjwVhUqOAxLC7XGtfKVk=";
+
+  meta = {
+    description = "CLI to save and load your compositors tree/layout";
+    homepage = "https://github.com/fabienjuif/swaytreesave";
+    changelog = "https://github.com/fabienjuif/swaytreesave/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      uzlkav
+    ];
+    mainProgram = "swaytreesave";
+    platforms = lib.platforms.linux;
+  };
+})

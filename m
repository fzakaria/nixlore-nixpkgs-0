From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmap: init at 0.3.2
Date: Fri, 01 Aug 2025 09:14:27 +0000
Message-ID: <430063.patch.c1cc6e6b832f@nixpkgs.nixlore.dev>
In-Reply-To: <430063@nixpkgs.nixlore.dev>
References: <430063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430063/commits/c1cc6e6b832fe77cc8087e9c1d325e4d40311cf9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmap/package.nix | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/gm/gmap/package.nix

diff --git a/pkgs/by-name/gm/gmap/package.nix b/pkgs/by-name/gm/gmap/package.nix
new file mode 100644
index 000000000000..9e0875d9a3e1
--- /dev/null
+++ b/pkgs/by-name/gm/gmap/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gmap";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "seeyebe";
+    repo = "gmap";
+    tag = finalAttrs.version;
+    hash = "sha256-L+Dv2B+ZbGW2loh7yOMwk4x5kRFaCc+n5FgAfCSbh3M=";
+  };
+
+  cargoHash = "sha256-awdNb81j7Zhh3aIMJh1d8LuZ8rlfBe0shk/GyNb1aiA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for visualizing Git activity";
+    longDescription = ''
+      gmap helps you understand your Git repository at a glance — not
+      just what changed, but when, how much, and by whom. Visualize
+      commit activity over time, spot churn-heavy files, explore
+      contributor dynamics, and more — all from your terminal.
+
+      Built for developers who live in the CLI and want quick,
+      powerful insights.
+    '';
+    homepage = "https://github.com/seeyebe/gmap";
+    changelog = "https://github.com/seeyebe/gmap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "gmap";
+  };
+})

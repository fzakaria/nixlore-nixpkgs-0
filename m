From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-feature-combinations: init at 0.0.52
Date: Fri, 08 May 2026 17:17:43 +0000
Message-ID: <518134.patch.7c92443205f0@nixpkgs.nixlore.dev>
In-Reply-To: <518134@nixpkgs.nixlore.dev>
References: <518134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518134/commits/7c92443205f09638dd8861e9c365c2c18e761ba1
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/cargo-feature-combinations/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-feature-combinations/package.nix

diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
new file mode 100644
index 000000000000..910217676c16
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cargo-feature-combinations";
+  version = "0.0.52";
+
+  src = fetchFromGitHub {
+    owner = "romnn";
+    repo = "cargo-feature-combinations";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e012XP2LsbcYC5oQYebvLzQvRzfjTSgIyngd/EpIYKY=";
+  };
+
+  cargoHash = "sha256-JcqVGS5EFED66e8BDXLqDz8OAjW3+/H4XkLb5mYV1Dc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo plugin to run commands against all combinations of features";
+    homepage = "https://github.com/romnn/cargo-feature-combinations";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      pinage404
+    ];
+    mainProgram = "cargo-feature-combinations";
+  };
+})

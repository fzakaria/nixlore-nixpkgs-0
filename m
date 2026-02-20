From: "Tobias Langendorf" <junglerobba@jngl.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grind: init at v0.8.1-alpha
Date: Fri, 20 Feb 2026 18:08:53 +0000
Message-ID: <492538.patch.9444f970dfc5@nixpkgs.nixlore.dev>
In-Reply-To: <492538@nixpkgs.nixlore.dev>
References: <492538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492538/commits/9444f970dfc51788133daa14706e2ab360367245
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grind/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gr/grind/package.nix

diff --git a/pkgs/by-name/gr/grind/package.nix b/pkgs/by-name/gr/grind/package.nix
new file mode 100644
index 000000000000..7f9b9280f0d1
--- /dev/null
+++ b/pkgs/by-name/gr/grind/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "grind";
+  version = "0.8.1-alpha";
+
+  src = fetchFromGitHub {
+    owner = "AnharHussainMiah";
+    repo = "grind";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lb/tvA3W+TxuTc7DsOrYup2iD4LuyM+qwIl9T2sESyo=";
+  };
+
+  cargoHash = "sha256-CYYtJnPPGSHtZta1qcM+rabeZn4TnOVoH7fiBrz6OCM=";
+
+  checkFlags = [
+    "--skip=integrity::tests::test_integrity_on_src_directory"
+  ];
+
+  meta = {
+    description = "Java builds, without the headache";
+    homepage = "https://github.com/AnharHussainMiah/grind";
+    downloadPage = "https://github.com/AnharHussainMiah/grind/releases";
+    changelog = "https://github.com/AnharHussainMiah/grind/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      junglerobba
+    ];
+  };
+})

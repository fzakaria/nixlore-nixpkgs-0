From: "BryanFRD" <bryanferrando59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lfsx: init at 1.14.1
Date: Thu, 03 Sep 2026 07:36:11 +0000
Message-ID: <559416.patch.368c43c031f4@nixpkgs.nixlore.dev>
In-Reply-To: <559416@nixpkgs.nixlore.dev>
References: <559416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559416/commits/368c43c031f479307aa869de536e09d9bce15644
X-GitHub-Login: BryanFRD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lf/lfsx/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/lf/lfsx/package.nix

diff --git a/pkgs/by-name/lf/lfsx/package.nix b/pkgs/by-name/lf/lfsx/package.nix
new file mode 100644
index 000000000000..bac29ce84255
--- /dev/null
+++ b/pkgs/by-name/lf/lfsx/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lfsx";
+  version = "1.14.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FerrLabs";
+    repo = "LFSX";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-muRfcKcc45cl7w9wy34xQh52McAzaCiO1liQ8rlSXwk=";
+  };
+
+  cargoHash = "sha256-wpGCB4nUJfJG/GahPBBlQrnVxPn2uF7hB852W53aKr4=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/lfsx";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, lightweight, secure Git LFS server";
+    homepage = "https://lfsx.dev";
+    changelog = "https://github.com/FerrLabs/LFSX/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ bryanfrd ];
+    mainProgram = "lfsx-server";
+    platforms = lib.platforms.unix;
+  };
+})

From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turso: 0.0.14 -> 0.3.2
Date: Sat, 18 Oct 2025 01:06:19 +0000
Message-ID: <453092.patch.785183dbc417@nixpkgs.nixlore.dev>
In-Reply-To: <453092@nixpkgs.nixlore.dev>
References: <453092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453092/commits/785183dbc417d299c7ec2d44c46106d3c8ee5589
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix   | 42 +++++++++++++++++++++++++++++
 pkgs/by-name/tu/tursodb/package.nix | 41 ----------------------------
 2 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/tu/turso/package.nix
 delete mode 100644 pkgs/by-name/tu/tursodb/package.nix

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
new file mode 100644
index 000000000000..f2315e5499a8
--- /dev/null
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "turso";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "tursodatabase";
+    repo = "turso";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-biElXD4d6h28Nq7LIjuL+at/y69TxnsJzvnEX8cOM9E=";
+  };
+
+  cargoHash = "sha256-G2VowcxnCRulQ4pJcpfJbH73vkG+KIteeUF1Hq8TEZg=";
+
+  cargoBuildFlags = [
+    "-p"
+    "turso_cli"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive SQL shell for Turso";
+    homepage = "https://github.com/tursodatabase/turso";
+    changelog = "https://github.com/tursodatabase/turso/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "tursodb";
+  };
+})
diff --git a/pkgs/by-name/tu/tursodb/package.nix b/pkgs/by-name/tu/tursodb/package.nix
deleted file mode 100644
index f0d1e1394d63..000000000000
--- a/pkgs/by-name/tu/tursodb/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  versionCheckHook,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "tursodb";
-  version = "0.0.14";
-
-  src = fetchFromGitHub {
-    owner = "tursodatabase";
-    repo = "turso";
-    tag = "v${version}";
-    hash = "sha256-t3bIW+HuuZzj3NOw2lnTZw9qxj7lGWtR8RbZF0rVbQ4=";
-  };
-
-  cargoHash = "sha256-DDUl/jojhDmSQY7iI/Dn+Lg4eNuNhj8jyakPtgg4d2k=";
-
-  cargoBuildFlags = [
-    "-p"
-    "turso_cli"
-  ];
-  cargoTestFlags = cargoBuildFlags;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-  versionCheckProgramArg = "--version";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Interactive SQL shell for Turso";
-    homepage = "https://github.com/tursodatabase/turso";
-    changelog = "https://github.com/tursodatabase/turso/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nartsiss ];
-    mainProgram = "tursodb";
-  };
-}

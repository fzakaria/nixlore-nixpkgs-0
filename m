From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmatrix: init at 0.3.3
Date: Sun, 09 Aug 2026 00:11:54 +0000
Message-ID: <550652.patch.0cc8218d8ff2@nixpkgs.nixlore.dev>
In-Reply-To: <550652@nixpkgs.nixlore.dev>
References: <550652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550652/commits/0cc8218d8ff233312bb5972b98e849f1b4469536
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmatrix/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmatrix/package.nix

diff --git a/pkgs/by-name/rm/rmatrix/package.nix b/pkgs/by-name/rm/rmatrix/package.nix
new file mode 100644
index 000000000000..d5602e9c3cbc
--- /dev/null
+++ b/pkgs/by-name/rm/rmatrix/package.nix
@@ -0,0 +1,33 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rmatrix";
+  version = "0.3.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Tripstack-Corp";
+    repo = "rmatrix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sViNj7paMY/3x9u6dKHKf+XQRgv+EYsYsooZSTAwrA4=";
+  };
+
+  cargoHash = "sha256-em16fNb4BZeTsZuaT5Bu/u2cc75iSjOcSDYU0qazefM=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Digital rain for modern terminals";
+    maintainers = with lib.maintainers; [ yarn ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+    homepage = "https://github.com/Tripstack-Corp/rmatrix";
+    mainProgram = "rmatrix";
+  };
+})

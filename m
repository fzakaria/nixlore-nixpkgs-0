From: "savalet" <savinien.petitjean@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scom: init at 1.0
Date: Thu, 09 Oct 2025 14:32:53 +0000
Message-ID: <450324.patch.82d7b30b1a27@nixpkgs.nixlore.dev>
In-Reply-To: <450324@nixpkgs.nixlore.dev>
References: <450324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450324/commits/82d7b30b1a27d517b6e60f4e67d4854268f35f80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix format

Use finalAttrs instead of rec

Remove postInstall phase

(cherry picked from commit a953086c649a29e612d830ef248da373c683572b)
---
 pkgs/by-name/sc/scom/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sc/scom/package.nix

diff --git a/pkgs/by-name/sc/scom/package.nix b/pkgs/by-name/sc/scom/package.nix
new file mode 100644
index 000000000000..c7e2f9821d5b
--- /dev/null
+++ b/pkgs/by-name/sc/scom/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finaAttrs: {
+  pname = "scom";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "crash-systems";
+    repo = "scom";
+    tag = finaAttrs.version;
+    hash = "sha256-z/y4SB0R3nxiBGAWLGBsRH0tncDuBxpjy6NGG8ZbIPw=";
+  };
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Minimal serial communication tool";
+    homepage = "https://github.com/crash-systems/scom";
+    mainProgram = "scom";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ savalet ];
+    platforms = lib.platforms.unix;
+  };
+})

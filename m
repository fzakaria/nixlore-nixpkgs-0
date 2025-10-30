From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxvdmtool: init at 0-unstable-2026-01-26
Date: Thu, 30 Oct 2025 20:08:52 +0000
Message-ID: <457079.patch.bb72df39df62@nixpkgs.nixlore.dev>
In-Reply-To: <457079@nixpkgs.nixlore.dev>
References: <457079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457079/commits/bb72df39df62d595129b759dc714033d4c2bc421
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxvdmtool/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuxvdmtool/package.nix

diff --git a/pkgs/by-name/tu/tuxvdmtool/package.nix b/pkgs/by-name/tu/tuxvdmtool/package.nix
new file mode 100644
index 000000000000..6db9813050ee
--- /dev/null
+++ b/pkgs/by-name/tu/tuxvdmtool/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "tuxvdmtool";
+  version = "0-unstable-2026-01-26";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "tuxvdmtool";
+    rev = "9a23e6260db4f721ffcebba13b604c1fbeb9191b";
+    hash = "sha256-Jo0lz3AEnaIKEpHSCTxQK/0jRdJR/a453PGXPAUJDXs=";
+  };
+
+  cargoHash = "sha256-bnBtchG87ya7nlf20Zv3htnZDN5jv29DKY+8nx5CK5o=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Apple Silicon to Apple Silicon VDM utility";
+    homepage = "https://github.com/AsahiLinux/tuxvdmtool";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "tuxvdmtool";
+    platforms = lib.platforms.linux;
+  };
+}

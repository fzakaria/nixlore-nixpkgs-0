From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxvdmtool: init at 0.2.0-unstable-2026-03-15
Date: Thu, 21 May 2026 16:56:02 +0000
Message-ID: <522719.patch.dcc80eaa05bf@nixpkgs.nixlore.dev>
In-Reply-To: <522719@nixpkgs.nixlore.dev>
References: <522719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522719/commits/dcc80eaa05bfdaefc7f8c3d004b40e4f4505eb51
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxvdmtool/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuxvdmtool/package.nix

diff --git a/pkgs/by-name/tu/tuxvdmtool/package.nix b/pkgs/by-name/tu/tuxvdmtool/package.nix
new file mode 100644
index 000000000000..ed5f8d321c50
--- /dev/null
+++ b/pkgs/by-name/tu/tuxvdmtool/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  name = "tuxvdmtool";
+  version = "0.2.0-unstable-2026-03-15";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "tuxvdmtool";
+    rev = "e1acae287feabb49e3ecafa56d7cbfa7c3182fc9";
+    hash = "sha256-7ewIidjb8NbgTkVYLzvLICHzwb6vBph5Iu+ZgIeDZXI=";
+  };
+
+  cargoHash = "sha256-bnBtchG87ya7nlf20Zv3htnZDN5jv29DKY+8nx5CK5o=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Linux Apple Silicon to Apple Silicon VDM utility";
+    homepage = "https://github.com/AsahiLinux/tuxvdmtool#readme";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mjm ];
+    mainProgram = "tuxvdmtool";
+    platforms = lib.platforms.linux;
+  };
+}

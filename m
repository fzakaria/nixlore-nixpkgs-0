From: "wolfram444" <kamiltox2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bleur: init at 0.0.7
Date: Fri, 08 May 2026 12:20:36 +0000
Message-ID: <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
In-Reply-To: <518042@nixpkgs.nixlore.dev>
References: <518042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518042/commits/5dfaead13cf51a91b6c23ca1ffcbadfffc3b369a
X-GitHub-Login: wolfram444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bleur/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/bl/bleur/package.nix

diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
new file mode 100644
index 000000000000..17d5345493a0
--- /dev/null
+++ b/pkgs/by-name/bl/bleur/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  pkg-config,
+  openssl,
+  rustPlatform,
+  fetchgit,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bleur";
+  version = "0.0.7";
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://git.oss.uzinfocom.uz/bleur/bleur.git";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-bFpOvnC2MILr3b+KdVOAvDGmEZM8LDlwGd04csk2l18=";
+  };
+
+  cargoHash = "sha256-edeegm0QeXqj0E46+BHcmJMU1Ewn6p9hi3WArDtyVnI=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+  strictDeps = true;
+
+  meta = {
+    description = "Template manager & buddy for bleur templates by Orzklv";
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "bleur";
+    homepage = "https://bleur.uz/";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      orzklv
+      bahrom04
+      wolfram444
+    ];
+  };
+})

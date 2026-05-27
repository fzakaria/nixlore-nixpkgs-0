From: "lords1nister1" <youubepro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vinz: init at 1.0.0
Date: Wed, 27 May 2026 17:11:17 +0000
Message-ID: <524929.patch.98a4a7fdd07a@nixpkgs.nixlore.dev>
In-Reply-To: <524929@nixpkgs.nixlore.dev>
References: <524929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524929/commits/98a4a7fdd07a9b23c549cd369c12e900a2042c1a
X-GitHub-Login: lords1nister1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinz/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/vi/vinz/package.nix

diff --git a/pkgs/by-name/vi/vinz/package.nix b/pkgs/by-name/vi/vinz/package.nix
new file mode 100644
index 000000000000..d3de99c4237e
--- /dev/null
+++ b/pkgs/by-name/vi/vinz/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation {
+  pname = "vinz";
+  version = "2026-04-25";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vinz-ux";
+    repo = "VinZ";
+    rev = "main";
+    hash = "sha256-CKZvxWBlMx7Ubcs5XqoIJ3+4A3N++Q0UTXDjNHnAoNU=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    make
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp vinz $out/bin/vinz
+    ln -s $out/bin/vinz $out/bin/vz
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A highly interactive, true-color, 3D raymarching, procedural graphics engine for the terminal";
+    homepage = "https://github.com/vinz-ux/VinZ";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lords1nister1 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "vinz";
+  };
+}

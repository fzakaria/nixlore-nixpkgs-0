From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] packaged sgnotes
Date: Wed, 15 Oct 2025 13:18:58 +0000
Message-ID: <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/4ab69e93811768d0434641a5bca938a735f525d9
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sglauncher/package.nix | 12 ++++-----
 pkgs/by-name/sg/sgnotes/package.nix    | 36 ++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/sg/sgnotes/package.nix

diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
index 71ea016e62ff..5110b1cb253a 100644
--- a/pkgs/by-name/sg/sglauncher/package.nix
+++ b/pkgs/by-name/sg/sglauncher/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitea, }:
+{ stdenv, fetchFromGitea, lib, pkgs, }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sglauncher";
@@ -15,13 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkgs.pkg-config ];
   buildInputs = [ pkgs.gtk3 ];
 
-  preBuild = ''
-    cd src
-  '';
-
   buildPhase = ''
+    cd src
     ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
   '';
+
   installPhase = ''
     mkdir -p $out/bin
     cp sglauncher $out/bin
@@ -33,5 +31,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ reylak ];
     mainProgram = "sglauncher";
-  })
-}
+  };
+})
diff --git a/pkgs/by-name/sg/sgnotes/package.nix b/pkgs/by-name/sg/sgnotes/package.nix
new file mode 100644
index 000000000000..b9c7663b26c5
--- /dev/null
+++ b/pkgs/by-name/sg/sgnotes/package.nix
@@ -0,0 +1,36 @@
+
+{ stdenv, fetchFromGitea, lib, pkgs, }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sgnotes";
+  version = "1.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ItsZariep";
+    repo = "SGNotes";
+    rev = finalAttrs.version;
+    hash = "sha256-WpQOtjPICbVB3TLSKXLa/7uw8rsWhBz4pljhTxWxLkw=";
+  };
+
+  nativeBuildInputs = [ pkgs.pkg-config ];
+  buildInputs = [ pkgs.gtk3 pkgs.gtksourceview4 ];
+
+  buildPhase = ''
+    cd src
+    ${pkgs.gnumake}/bin/make SHELL=${pkgs.bash}/bin/bash
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sgnotes $out/bin
+  '';
+
+  meta = {
+    description = "Simple GTK Notes App";
+    homepage = "https://codeberg.org/ItsZariep/SGNotes";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ reylak ];
+    mainProgram = "sgnotes";
+  };
+})

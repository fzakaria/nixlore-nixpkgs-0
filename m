From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] googlesans-code: init at 6.000 Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
Date: Fri, 01 Aug 2025 17:35:51 +0000
Message-ID: <430178.patch.d8c4d45f7fa0@nixpkgs.nixlore.dev>
In-Reply-To: <430178@nixpkgs.nixlore.dev>
References: <430178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430178/commits/d8c4d45f7fa0c35488936a1332c4b852e9fd4d0c
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontc/package.nix           |  5 ++-
 pkgs/by-name/go/googlesans-code/package.nix | 50 +++++++++++++++++++++
 2 files changed, 53 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/go/googlesans-code/package.nix

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index aee36b4ddb76..6fab082752d5 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "fontc";
-    rev = "fontc-v${version}";
+    tag = "fontc-v${version}";
     hash = "sha256-Zr2nJRNY1vLGhVOGC3KSWbd4cQReO/F8Wgzx3y/qPFc=";
   };
   buildAndTestSubdir = "fontc";
@@ -27,8 +27,9 @@ rustPlatform.buildRustPackage rec {
   };
 
   meta = {
-    description = "Wherein we pursue oxidizing (context: https://github.com/googlefonts/oxidize) fontmake";
+    description = "Wherein we pursue oxidizing fontmake";
     homepage = "https://github.com/googlefonts/fontc";
+    changelog = "https://github.com/googlefonts/fontc/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ shiphan ];
     mainProgram = "fontc";
diff --git a/pkgs/by-name/go/googlesans-code/package.nix b/pkgs/by-name/go/googlesans-code/package.nix
new file mode 100644
index 000000000000..2ac93cc688d7
--- /dev/null
+++ b/pkgs/by-name/go/googlesans-code/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fontc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "googlesans-code";
+  version = "6.000";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "googlesans-code";
+    tag = "v${version}";
+    hash = "sha256-FPpxJGsx1uAen2QKhJmVBpFIlQk3ObieeZdrWIAR+oQ=";
+  };
+
+  nativeBuildInputs = [
+    fontc
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p fonts/variable
+    fontc sources/GoogleSansCode.glyphspackage --flatten-components --decompose-transformed-components --output-file "fonts/variable/GoogleSansCode[wght].ttf"
+    fontc sources/GoogleSansCode-Italic.glyphspackage --flatten-components --decompose-transformed-components --output-file "fonts/variable/GoogleSansCode-Italic[wght].ttf"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/googlesans-code
+    cp fonts/variable/* $out/share/fonts/googlesans-code/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Google Sans Code font family";
+    homepage = "https://github.com/googlefonts/googlesans-code";
+    changelog = "https://github.com/googlefonts/googlesans-code/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ shiphan ];
+    platforms = lib.platforms.all;
+  };
+}

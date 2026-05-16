From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxiv: migrate to by-name, modernize
Date: Sat, 16 May 2026 08:59:21 +0000
Message-ID: <520770.patch.686eab80918a@nixpkgs.nixlore.dev>
In-Reply-To: <520770@nixpkgs.nixlore.dev>
References: <520770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520770/commits/686eab80918a78ca69081d7823e472d820b2f2e1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tag, hash, strictDeps, structuredAttrs

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/graphics/sxiv/default.nix | 47 -------------------
 pkgs/by-name/sx/sxiv/package.nix            | 50 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 50 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/graphics/sxiv/default.nix
 create mode 100644 pkgs/by-name/sx/sxiv/package.nix

diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
deleted file mode 100644
index 20b813d59904..000000000000
--- a/pkgs/applications/graphics/sxiv/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libxft,
-  imlib2,
-  giflib,
-  libexif,
-  conf ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sxiv";
-  version = "26";
-
-  src = fetchFromGitHub {
-    owner = "muennich";
-    repo = "sxiv";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0xaawlfdy7b277m38mgg4423kd7p1ffn0dq4hciqs6ivbb3q9c4f";
-  };
-
-  configFile = lib.optionalString (conf != null) (builtins.toFile "config.def.h" conf);
-  preBuild = lib.optionalString (conf != null) "cp ${finalAttrs.configFile} config.def.h";
-
-  buildInputs = [
-    libxft
-    imlib2
-    giflib
-    libexif
-  ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  postInstall = ''
-    install -Dt $out/share/applications sxiv.desktop
-  '';
-
-  meta = {
-    description = "Simple X Image Viewer";
-    homepage = "https://github.com/muennich/sxiv";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ h7x4 ];
-    mainProgram = "sxiv";
-  };
-})
diff --git a/pkgs/by-name/sx/sxiv/package.nix b/pkgs/by-name/sx/sxiv/package.nix
new file mode 100644
index 000000000000..38ee448bdfa7
--- /dev/null
+++ b/pkgs/by-name/sx/sxiv/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libxft,
+  imlib2Full,
+  giflib,
+  libexif,
+  conf ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sxiv";
+  version = "26";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "muennich";
+    repo = "sxiv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jrCEx1o7Go0jgwQ3YJ0L97Q5BCHvVTTqOWId3xzlSnU=";
+  };
+
+  configFile = lib.optionalString (conf != null) (builtins.toFile "config.def.h" conf);
+  preBuild = lib.optionalString (conf != null) "cp ${finalAttrs.configFile} config.def.h";
+
+  buildInputs = [
+    libxft
+    imlib2Full
+    giflib
+    libexif
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postInstall = ''
+    install -Dt $out/share/applications sxiv.desktop
+  '';
+
+  meta = {
+    description = "Simple X Image Viewer";
+    homepage = "https://github.com/muennich/sxiv";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ h7x4 ];
+    mainProgram = "sxiv";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ff153d3cf05..c4ecea237155 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10089,10 +10089,6 @@ with pkgs;
     })
   );
 
-  sxiv = callPackage ../applications/graphics/sxiv {
-    imlib2 = imlib2Full;
-  };
-
   dropbox = callPackage ../applications/networking/dropbox { };
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };

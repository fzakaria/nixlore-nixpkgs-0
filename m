From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amoeba-data: move to by-name, modernize
Date: Thu, 09 Oct 2025 16:55:05 +0000
Message-ID: <450363.patch.9df9e47f5ea8@nixpkgs.nixlore.dev>
In-Reply-To: <450363@nixpkgs.nixlore.dev>
References: <450363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450363/commits/9df9e47f5ea8471dde0a6fb76279e4007ccb3662
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amoeba-data/package.nix | 28 +++++++++++++++++++++++++
 pkgs/games/amoeba/data.nix              | 28 -------------------------
 pkgs/top-level/all-packages.nix         |  1 -
 3 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/am/amoeba-data/package.nix
 delete mode 100644 pkgs/games/amoeba/data.nix

diff --git a/pkgs/by-name/am/amoeba-data/package.nix b/pkgs/by-name/am/amoeba-data/package.nix
new file mode 100644
index 000000000000..2803d8d46728
--- /dev/null
+++ b/pkgs/by-name/am/amoeba-data/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amoeba-data";
+  version = "1.1";
+
+  src = fetchurl {
+    url = "http://http.debian.net/debian/pool/non-free/a/amoeba-data/amoeba-data_${finalAttrs.version}.orig.tar.gz";
+    hash = "sha256-b0kwUVC5U1/aygGvpCgD1SLy+i/1c5vkIsEOs0Om7K0=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/amoeba
+    cp demo.dat $out/share/amoeba/
+  '';
+
+  meta = {
+    description = "Fast-paced, polished OpenGL demonstration by Excess (data files)";
+    homepage = "https://packages.qa.debian.org/a/amoeba-data.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ dezgeg ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/games/amoeba/data.nix b/pkgs/games/amoeba/data.nix
deleted file mode 100644
index fcffe73b1d62..000000000000
--- a/pkgs/games/amoeba/data.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "amoeba-data";
-  version = "1.1";
-
-  src = fetchurl {
-    url = "http://http.debian.net/debian/pool/non-free/a/amoeba-data/amoeba-data_${version}.orig.tar.gz";
-    sha256 = "1bgclr1v63n14bj9nwzm5zxg48nm0cla9bq1rbd5ylxra18k0jbg";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/amoeba
-    cp demo.dat $out/share/amoeba/
-  '';
-
-  meta = with lib; {
-    description = "Fast-paced, polished OpenGL demonstration by Excess (data files)";
-    homepage = "https://packages.qa.debian.org/a/amoeba-data.html";
-    license = licenses.unfree;
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..a835acbcc8ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13298,7 +13298,6 @@ with pkgs;
   qgo = libsForQt5.callPackage ../games/qgo { };
 
   amoeba = callPackage ../games/amoeba { };
-  amoeba-data = callPackage ../games/amoeba/data.nix { };
 
   anki = callPackage ../games/anki {
     protobuf = protobuf_31;

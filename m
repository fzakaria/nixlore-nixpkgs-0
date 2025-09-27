From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] melmatcheq-lv2: move to by-name
Date: Sat, 27 Sep 2025 08:59:11 +0000
Message-ID: <446584.patch.0f059225868c@nixpkgs.nixlore.dev>
In-Reply-To: <446584@nixpkgs.nixlore.dev>
References: <446584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446584/commits/0f059225868cb2d00974fd145899d7f3b4371605
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/melmatcheq.lv2/default.nix          | 40 -------------------
 pkgs/by-name/me/melmatcheq-lv2/package.nix    | 40 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 41 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/audio/melmatcheq.lv2/default.nix
 create mode 100644 pkgs/by-name/me/melmatcheq-lv2/package.nix

diff --git a/pkgs/applications/audio/melmatcheq.lv2/default.nix b/pkgs/applications/audio/melmatcheq.lv2/default.nix
deleted file mode 100644
index 6d2d3c991488..000000000000
--- a/pkgs/applications/audio/melmatcheq.lv2/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  xorg,
-  xorgproto,
-  cairo,
-  lv2,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "MelMatchEQ.lv2";
-  version = "0.1";
-
-  src = fetchFromGitHub {
-    owner = "brummer10";
-    repo = "MelMatchEQ.lv2";
-    rev = "v${version}";
-    sha256 = "1s805jgb9msxfq9047s7pxrngizb00w8sm4z94iii80ba65rd20x";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    xorg.libX11
-    xorgproto
-    cairo
-    lv2
-  ];
-
-  installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/brummer10/MelMatchEQ.lv2";
-    description = "Profiling EQ using a 26 step Mel Frequency Band";
-    maintainers = with maintainers; [ magnetophon ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/me/melmatcheq-lv2/package.nix b/pkgs/by-name/me/melmatcheq-lv2/package.nix
new file mode 100644
index 000000000000..6d2d3c991488
--- /dev/null
+++ b/pkgs/by-name/me/melmatcheq-lv2/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  xorg,
+  xorgproto,
+  cairo,
+  lv2,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "MelMatchEQ.lv2";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "MelMatchEQ.lv2";
+    rev = "v${version}";
+    sha256 = "1s805jgb9msxfq9047s7pxrngizb00w8sm4z94iii80ba65rd20x";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    xorg.libX11
+    xorgproto
+    cairo
+    lv2
+  ];
+
+  installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/brummer10/MelMatchEQ.lv2";
+    description = "Profiling EQ using a 26 step Mel Frequency Band";
+    maintainers = with maintainers; [ magnetophon ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cc07973a4efa..f8bdfab02049 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1602,6 +1602,7 @@ mapAliases {
   mailcore2 = throw "'mailcore2' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   mailctl = throw "mailctl has been renamed to oama"; # Added 2024-08-19
   mailman-rss = throw "The mailman-rss package was dropped since it was unmaintained."; # Added 2024-06-21
+  melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
   mariadb_105 = throw "'mariadb_105' has been removed because it reached its End of Life. Consider upgrading to 'mariadb_106'."; # Added 2025-04-26
   mariadb_110 = throw "mariadb_110 has been removed from nixpkgs, please switch to another version like mariadb_114"; # Added 2024-08-15
   mariadb-client = hiPrio mariadb.client; # added 2019.07.28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f06aa63af472..e5e7bdaba66a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12166,8 +12166,6 @@ with pkgs;
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
-  melmatcheq.lv2 = callPackage ../applications/audio/melmatcheq.lv2 { };
-
   mendeley = libsForQt5.callPackage ../applications/office/mendeley {
     gconf = gnome2.GConf;
   };

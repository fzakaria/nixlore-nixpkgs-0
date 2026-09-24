From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsrs2: drop
Date: Thu, 24 Sep 2026 10:05:37 +0000
Message-ID: <566465.patch.a8cb7e4ed506@nixpkgs.nixlore.dev>
In-Reply-To: <566465@nixpkgs.nixlore.dev>
References: <566465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566465/commits/a8cb7e4ed50666ba34613a73952023cc32417988
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyrus-imapd/package.nix |  4 ----
 pkgs/by-name/li/libsrs2/package.nix     | 26 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/li/libsrs2/package.nix

diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
index 5d9756c68d4d..afac4d2d6abb 100644
--- a/pkgs/by-name/cy/cyrus-imapd/package.nix
+++ b/pkgs/by-name/cy/cyrus-imapd/package.nix
@@ -28,7 +28,6 @@
   libical,
   libmysqlclient,
   libpq,
-  libsrs2,
   libuuid,
   libxml2,
   nghttp2,
@@ -54,7 +53,6 @@
   enableMurder ? true,
   enableNNTP ? false,
   enableReplication ? true,
-  enableSrs ? true,
   enableUnitTests ? true,
   enableXapian ? true,
   withLibcap ? true,
@@ -95,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     zlib
     bison
-    libsrs2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap ]
   ++ lib.optionals (enableHttp || enableCalalarmd || enableJMAP) [
@@ -158,7 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-pidfile=/run/cyrus/master.pid"
     (lib.enableFeature enableAutoCreate "autocreate")
-    (lib.enableFeature enableSrs "srs")
     (lib.enableFeature enableIdled "idled")
     (lib.enableFeature enableMurder "murder")
     (lib.enableFeature enableBackup "backup")
diff --git a/pkgs/by-name/li/libsrs2/package.nix b/pkgs/by-name/li/libsrs2/package.nix
deleted file mode 100644
index b498601ab247..000000000000
--- a/pkgs/by-name/li/libsrs2/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libsrs2";
-  version = "1.0.18";
-
-  src = fetchurl {
-    url = "https://www.libsrs2.org/srs/libsrs2-${finalAttrs.version}.tar.gz";
-    sha256 = "9d1191b705d7587a5886736899001d04168392bbb6ed6345a057ade50943a492";
-  };
-
-  meta = {
-    description = "Next generation SRS library from the original designer of SRS";
-    mainProgram = "srs";
-    license = with lib.licenses; [
-      gpl2
-      bsd3
-    ];
-    homepage = "https://www.libsrs2.org/";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3122d2a50de..52a0409ffccc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1414,6 +1414,7 @@ mapAliases {
   libsmartcols = warnAlias "'util-linux' should be used instead of 'libsmartcols'" util-linux; # Added 2025-09-03
   libsoup = throw "'libsoup' has been renamed to/replaced by 'libsoup_2_4'"; # Converted to throw 2025-10-27
   libsoup_2_4 = throw "'libsoup_2_4' has been removed as it was end-of-life and has many known unfixed security issues. Consider migrating to 'libsoup_3' instead"; # Added 2026-06-07
+  libsrs2 = throw "'libsrs2' has been removed as it was not maintained"; # Added 2026-09-19
   libtap = throw "libtap has been removed, as it was unused and deprecated by its author in favour of cmocka"; # Added 2025-09-16
   libtcod = throw "'libtcod' has been removed due to being unused and having an incompatible build-system"; # Added 2025-10-04
   libtensorflow-bin = throw "'libtensorflow-bin' has been renamed to/replaced by 'libtensorflow'"; # Converted to throw 2025-10-27

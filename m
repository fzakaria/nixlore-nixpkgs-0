From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libguestfs-appliance: rename to libguestfs-appliance-fedora
Date: Thu, 04 Dec 2025 23:50:53 +0000
Message-ID: <467947.patch.049f60181aa7@nixpkgs.nixlore.dev>
In-Reply-To: <467947@nixpkgs.nixlore.dev>
References: <467947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467947/commits/049f60181aa7ff5493aaa96026757e4347258bea
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libguestfs-appliance-fedora/package.nix   | 37 ++++++++++++++++++
 .../li/libguestfs-appliance/package.nix       | 39 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 38 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
 delete mode 100644 pkgs/by-name/li/libguestfs-appliance/package.nix

diff --git a/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
new file mode 100644
index 000000000000..39c80a5be646
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "libguestfs-appliance-fedora";
+  version = "1.56.0";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
+    hash = "sha256-YbJlNaogMyutdtc7d+etyJvdd//yE8tedsZfkGXJr54=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp README.fixed initrd kernel root $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fedora-based upstream VM appliance disk image used in libguestfs package";
+    homepage = "https://libguestfs.org";
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ lukts30 ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ ];
+    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
+  };
+}
diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
deleted file mode 100644
index c6e6274dbd8c..000000000000
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "libguestfs-appliance";
-  version = "1.56.0";
-
-  src = fetchurl {
-    url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-YbJlNaogMyutdtc7d+etyJvdd//yE8tedsZfkGXJr54=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp README.fixed initrd kernel root $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "VM appliance disk image used in libguestfs package";
-    homepage = "https://libguestfs.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    maintainers = with lib.maintainers; [ lukts30 ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3eb7c00c46e3..273339854a7d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1070,6 +1070,7 @@ mapAliases {
   libGDSII = libgdsii; # Added 2026-02-08
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
+  libguestfs-appliance = lib.warnOnInstantiate "'libguestfs-appliance' has been renamed to 'libguestfs-appliance-fedora'; also consider using 'libguestfs-appliance-nixos' instead" libguestfs-appliance-fedora; # Added 2025-12-06
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
   libHX = libhx; # Added 2026-02-08
   libICE = libice; # Added 2026-02-04

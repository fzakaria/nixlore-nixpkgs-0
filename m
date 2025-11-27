From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libguestfs-appliance: rename to libguestfs-appliance-fedora
Date: Thu, 27 Nov 2025 12:22:13 +0000
Message-ID: <465581.patch.60a6c9786461@nixpkgs.nixlore.dev>
In-Reply-To: <465581@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581/commits/60a6c978646153d7a17f20297a5cac0d3ef19cda
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libguestfs-appliance-fedora/package.nix   | 39 +++++++++++++++++++
 .../li/libguestfs-appliance/package.nix       | 39 -------------------
 .../li/libguestfs-with-appliance/package.nix  |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
 delete mode 100644 pkgs/by-name/li/libguestfs-appliance/package.nix

diff --git a/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
new file mode 100644
index 000000000000..584943cf88b0
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
@@ -0,0 +1,39 @@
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
+    url = "http://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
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
+  meta = with lib; {
+    description = "VM appliance disk image used in libguestfs package";
+    homepage = "https://libguestfs.org";
+    license = with licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    maintainers = with maintainers; [ lukts30 ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
+  };
+}
diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
deleted file mode 100644
index 76afaad99eff..000000000000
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
-    url = "http://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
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
-  meta = with lib; {
-    description = "VM appliance disk image used in libguestfs package";
-    homepage = "https://libguestfs.org";
-    license = with licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    maintainers = with maintainers; [ lukts30 ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
-  };
-}
diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
index 255177a193ba..b8764514a3ee 100644
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   libguestfs,
-  libguestfs-appliance,
+  libguestfs-appliance-fedora,
 }:
 
 let
-  appliance = libguestfs-appliance;
+  appliance = libguestfs-appliance-fedora;
   # check explicit forward compatibility declaration:
   # then do not warn if older appliance if known to work fine with newer libguestfs
   libguestfsCompatible =
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8907b04285ff..981da49207ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -828,6 +828,7 @@ mapAliases {
   libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
+  libguestfs-appliance = lib.warnOnInstantiate "'libguestfs-appliance' has been renamed to 'libguestfs-appliance-fedora'; also consider using 'libguestfs-appliance-nixos' instead" libguestfs-appliance-fedora; # Added 2025-11-28
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
   libiconv-darwin = throw "'libiconv-darwin' has been renamed to/replaced by 'darwin.libiconv'"; # Converted to throw 2025-10-27
   libixp_hg = throw "'libixp_hg' has been renamed to/replaced by 'libixp'"; # Converted to throw 2025-10-27

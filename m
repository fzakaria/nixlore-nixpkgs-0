From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tinc: migrate to by-name
Date: Sat, 30 May 2026 13:46:55 +0000
Message-ID: <525959.patch.81ca8c3e5651@nixpkgs.nixlore.dev>
In-Reply-To: <525959@nixpkgs.nixlore.dev>
References: <525959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525959/commits/81ca8c3e5651ba7bc2b34404684c32c1a218b97a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinc/package.nix       | 45 ++++++++++++++++++++++++++
 pkgs/tools/networking/tinc/default.nix | 45 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/ti/tinc/package.nix
 delete mode 100644 pkgs/tools/networking/tinc/default.nix

diff --git a/pkgs/by-name/ti/tinc/package.nix b/pkgs/by-name/ti/tinc/package.nix
new file mode 100644
index 000000000000..90a633dd49a4
--- /dev/null
+++ b/pkgs/by-name/ti/tinc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  lzo,
+  openssl,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.0.36";
+  pname = "tinc";
+
+  src = fetchurl {
+    url = "https://www.tinc-vpn.org/packages/tinc-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QPc7s/rMSA7/4OdxRCpwb/BIjt6npfJQXUzLKqgWMQg=";
+  };
+
+  buildInputs = [
+    lzo
+    openssl
+    zlib
+  ];
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ];
+
+  #passthru.tests = { inherit (nixosTests) tinc; }; # test uses tinc_pre
+
+  meta = {
+    description = "VPN daemon with full mesh routing";
+    longDescription = ''
+      tinc is a Virtual Private Network (VPN) daemon that uses tunnelling and
+      encryption to create a secure private network between hosts on the
+      Internet.  It features full mesh routing, as well as encryption,
+      authentication, compression and ethernet bridging.
+    '';
+    homepage = "http://www.tinc-vpn.org/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "tincd";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/networking/tinc/default.nix b/pkgs/tools/networking/tinc/default.nix
deleted file mode 100644
index 90a633dd49a4..000000000000
--- a/pkgs/tools/networking/tinc/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  lzo,
-  openssl,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.36";
-  pname = "tinc";
-
-  src = fetchurl {
-    url = "https://www.tinc-vpn.org/packages/tinc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QPc7s/rMSA7/4OdxRCpwb/BIjt6npfJQXUzLKqgWMQg=";
-  };
-
-  buildInputs = [
-    lzo
-    openssl
-    zlib
-  ];
-
-  configureFlags = [
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-  ];
-
-  #passthru.tests = { inherit (nixosTests) tinc; }; # test uses tinc_pre
-
-  meta = {
-    description = "VPN daemon with full mesh routing";
-    longDescription = ''
-      tinc is a Virtual Private Network (VPN) daemon that uses tunnelling and
-      encryption to create a secure private network between hosts on the
-      Internet.  It features full mesh routing, as well as encryption,
-      authentication, compression and ethernet bridging.
-    '';
-    homepage = "http://www.tinc-vpn.org/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "tincd";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbf30e111307..6d364a3b98ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3224,8 +3224,6 @@ with pkgs;
     extraFonts = true;
   };
 
-  tinc = callPackage ../tools/networking/tinc { };
-
   tldr-hs = haskellPackages.tldr;
 
   tmuxPlugins = recurseIntoAttrs (callPackage ../misc/tmux-plugins { });

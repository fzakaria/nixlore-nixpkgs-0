From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tinc_pre: migrate to by-name
Date: Sat, 30 May 2026 13:46:53 +0000
Message-ID: <525959.patch.a578c315bd0a@nixpkgs.nixlore.dev>
In-Reply-To: <525959@nixpkgs.nixlore.dev>
References: <525959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525959/commits/a578c315bd0adeafb457394f8a8bcf1b2c014da5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinc_pre/package.nix | 75 ++++++++++++++++++++++++++++
 pkgs/tools/networking/tinc/pre.nix   | 75 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 75 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/ti/tinc_pre/package.nix
 delete mode 100644 pkgs/tools/networking/tinc/pre.nix

diff --git a/pkgs/by-name/ti/tinc_pre/package.nix b/pkgs/by-name/ti/tinc_pre/package.nix
new file mode 100644
index 000000000000..093076844a38
--- /dev/null
+++ b/pkgs/by-name/ti/tinc_pre/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  texinfo,
+  ncurses,
+  readline,
+  zlib,
+  lzo,
+  openssl,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tinc";
+  version = "1.1pre18";
+
+  src = fetchFromGitHub {
+    owner = "gsliepen";
+    repo = "tinc";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-1anjTUlVLx57FlUqGwBd590lfkZ2MmrM1qRcMl4P7Sg=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+    "info"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    texinfo
+  ];
+  buildInputs = [
+    ncurses
+    readline
+    zlib
+    lzo
+    openssl
+  ];
+
+  # needed so the build doesn't need to run git to find out the version.
+  prePatch = ''
+    substituteInPlace configure.ac --replace UNKNOWN ${finalAttrs.version}
+    echo "${finalAttrs.version}" > configure-version
+    echo "https://tinc-vpn.org/git/browse?p=tinc;a=log;h=refs/tags/release-${finalAttrs.version}" > ChangeLog
+    sed -i '/AC_INIT/s/m4_esyscmd_s.*/${finalAttrs.version})/' configure.ac
+  '';
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+  ];
+
+  passthru.tests = { inherit (nixosTests) tinc; };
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
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      lassulus
+      mic92
+    ];
+  };
+})
diff --git a/pkgs/tools/networking/tinc/pre.nix b/pkgs/tools/networking/tinc/pre.nix
deleted file mode 100644
index 093076844a38..000000000000
--- a/pkgs/tools/networking/tinc/pre.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  texinfo,
-  ncurses,
-  readline,
-  zlib,
-  lzo,
-  openssl,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tinc";
-  version = "1.1pre18";
-
-  src = fetchFromGitHub {
-    owner = "gsliepen";
-    repo = "tinc";
-    tag = "release-${finalAttrs.version}";
-    hash = "sha256-1anjTUlVLx57FlUqGwBd590lfkZ2MmrM1qRcMl4P7Sg=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-    "info"
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    texinfo
-  ];
-  buildInputs = [
-    ncurses
-    readline
-    zlib
-    lzo
-    openssl
-  ];
-
-  # needed so the build doesn't need to run git to find out the version.
-  prePatch = ''
-    substituteInPlace configure.ac --replace UNKNOWN ${finalAttrs.version}
-    echo "${finalAttrs.version}" > configure-version
-    echo "https://tinc-vpn.org/git/browse?p=tinc;a=log;h=refs/tags/release-${finalAttrs.version}" > ChangeLog
-    sed -i '/AC_INIT/s/m4_esyscmd_s.*/${finalAttrs.version})/' configure.ac
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-  ];
-
-  passthru.tests = { inherit (nixosTests) tinc; };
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
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      lassulus
-      mic92
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7ccbe0f949d..fbf30e111307 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3226,8 +3226,6 @@ with pkgs;
 
   tinc = callPackage ../tools/networking/tinc { };
 
-  tinc_pre = callPackage ../tools/networking/tinc/pre.nix { };
-
   tldr-hs = haskellPackages.tldr;
 
   tmuxPlugins = recurseIntoAttrs (callPackage ../misc/tmux-plugins { });

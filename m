From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sinit: migrate to by-name
Date: Mon, 20 Apr 2026 16:47:46 +0000
Message-ID: <511793.patch.53465de5d1dc@nixpkgs.nixlore.dev>
In-Reply-To: <511793@nixpkgs.nixlore.dev>
References: <511793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511793/commits/53465de5d1dc833d7d34d8cb26aa220a353ace6a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sinit/package.nix        | 44 ++++++++++++++++++++++++
 pkgs/os-specific/linux/sinit/default.nix | 44 ------------------------
 pkgs/top-level/all-packages.nix          |  5 ---
 3 files changed, 44 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/si/sinit/package.nix
 delete mode 100644 pkgs/os-specific/linux/sinit/default.nix

diff --git a/pkgs/by-name/si/sinit/package.nix b/pkgs/by-name/si/sinit/package.nix
new file mode 100644
index 000000000000..5102a52bd1a7
--- /dev/null
+++ b/pkgs/by-name/si/sinit/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  rcinit ? "/etc/rc.d/rc.init",
+  rcshutdown ? "/etc/rc.d/rc.shutdown",
+  rcreboot ? null,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sinit";
+  version = "1.1";
+
+  src = fetchgit {
+    url = "https://git.suckless.org/sinit/";
+    sha256 = "sha256-VtXkgixgElKKOT26uKN9feXDVjjtSgTWvcgk5o5MLmw=";
+    tag = "v${version}";
+  };
+  buildInputs = [
+    (lib.getOutput "static" stdenv.cc.libc)
+  ];
+  makeFlags = [ "PREFIX=$(out)" ];
+  preConfigure =
+    ""
+    + (lib.optionalString (
+      rcinit != null
+    ) ''sed -re 's@(rcinitcmd[^"]*")[^"]*"@\1${rcinit}"@' -i config.def.h; '')
+    + (lib.optionalString (
+      rcshutdown != null
+    ) ''sed -re 's@(rc(reboot|poweroff)cmd[^"]*")[^"]*"@\1${rcshutdown}"@' -i config.def.h; '')
+    + (lib.optionalString (
+      rcreboot != null
+    ) ''sed -re 's@(rc(reboot)cmd[^"]*")[^"]*"@\1${rcreboot}"@' -i config.def.h; '');
+
+  meta = {
+    description = "Very minimal Linux init implementation from suckless.org";
+    mainProgram = "sinit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+    homepage = "https://tools.suckless.org/sinit";
+    downloadPage = "https://git.suckless.org/sinit";
+  };
+}
diff --git a/pkgs/os-specific/linux/sinit/default.nix b/pkgs/os-specific/linux/sinit/default.nix
deleted file mode 100644
index 2272c3a43ef5..000000000000
--- a/pkgs/os-specific/linux/sinit/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  rcinit ? null,
-  rcshutdown ? null,
-  rcreboot ? null,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sinit";
-  version = "1.1";
-
-  src = fetchgit {
-    url = "https://git.suckless.org/sinit/";
-    sha256 = "sha256-VtXkgixgElKKOT26uKN9feXDVjjtSgTWvcgk5o5MLmw=";
-    tag = "v${version}";
-  };
-  buildInputs = [
-    (lib.getOutput "static" stdenv.cc.libc)
-  ];
-  makeFlags = [ "PREFIX=$(out)" ];
-  preConfigure =
-    ""
-    + (lib.optionalString (
-      rcinit != null
-    ) ''sed -re 's@(rcinitcmd[^"]*")[^"]*"@\1${rcinit}"@' -i config.def.h; '')
-    + (lib.optionalString (
-      rcshutdown != null
-    ) ''sed -re 's@(rc(reboot|poweroff)cmd[^"]*")[^"]*"@\1${rcshutdown}"@' -i config.def.h; '')
-    + (lib.optionalString (
-      rcreboot != null
-    ) ''sed -re 's@(rc(reboot)cmd[^"]*")[^"]*"@\1${rcreboot}"@' -i config.def.h; '');
-
-  meta = {
-    description = "Very minimal Linux init implementation from suckless.org";
-    mainProgram = "sinit";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
-    homepage = "https://tools.suckless.org/sinit";
-    downloadPage = "https://git.suckless.org/sinit";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5851bf04a461..f2e3ae7b26df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8716,11 +8716,6 @@ with pkgs;
     protobuf = protobuf_33;
   };
 
-  sinit = callPackage ../os-specific/linux/sinit {
-    rcinit = "/etc/rc.d/rc.init";
-    rcshutdown = "/etc/rc.d/rc.shutdown";
-  };
-
   sysdig = callPackage ../os-specific/linux/sysdig {
     kernel = null;
   }; # sysdig is a client, for a driver look at linuxPackagesFor

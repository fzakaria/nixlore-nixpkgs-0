From: "Bang Lee" <qusicx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] slstatus: migrate to pkgs/by-name
Date: Tue, 12 Aug 2025 02:49:12 +0000
Message-ID: <432977.patch.4cc1e8b7b574@nixpkgs.nixlore.dev>
In-Reply-To: <432977@nixpkgs.nixlore.dev>
References: <432977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432977/commits/4cc1e8b7b574fe304048f6b6fe5503b843ff14c3
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slstatus/default.nix | 63 ---------------------
 pkgs/by-name/sl/slstatus/package.nix        | 63 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/misc/slstatus/default.nix
 create mode 100644 pkgs/by-name/sl/slstatus/package.nix

diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
deleted file mode 100644
index 9790bccb2c19..000000000000
--- a/pkgs/applications/misc/slstatus/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  pkg-config,
-  writeText,
-  libX11,
-  libXau,
-  libXdmcp,
-  config,
-  conf ? config.slstatus.conf or null,
-  patches ? config.slstatus.patches or [ ],
-  extraLibs ? config.slstatus.extraLibs or [ ],
-  # update script dependencies
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "slstatus";
-  version = "1.1";
-
-  src = fetchgit {
-    url = "https://git.suckless.org/slstatus";
-    rev = version;
-    hash = "sha256-MRDovZpQsvnLEvsbJNBzprkzQQ4nIs1T9BLT+tSGta8=";
-  };
-
-  preBuild =
-    let
-      configFile =
-        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
-    in
-    ''
-      ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
-      makeFlagsArray+=(LDLIBS="-lX11 -lxcb -lXau -lXdmcp" CC=$CC)
-    '';
-
-  inherit patches;
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libX11
-    libXau
-    libXdmcp
-  ]
-  ++ extraLibs;
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    homepage = "https://tools.suckless.org/slstatus/";
-    description = "Status monitor for window managers that use WM_NAME like dwm";
-    license = licenses.isc;
-    maintainers = with maintainers; [
-      oxzi
-      qusic
-    ];
-    platforms = platforms.linux;
-    mainProgram = "slstatus";
-  };
-}
diff --git a/pkgs/by-name/sl/slstatus/package.nix b/pkgs/by-name/sl/slstatus/package.nix
new file mode 100644
index 000000000000..9790bccb2c19
--- /dev/null
+++ b/pkgs/by-name/sl/slstatus/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  pkg-config,
+  writeText,
+  libX11,
+  libXau,
+  libXdmcp,
+  config,
+  conf ? config.slstatus.conf or null,
+  patches ? config.slstatus.patches or [ ],
+  extraLibs ? config.slstatus.extraLibs or [ ],
+  # update script dependencies
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slstatus";
+  version = "1.1";
+
+  src = fetchgit {
+    url = "https://git.suckless.org/slstatus";
+    rev = version;
+    hash = "sha256-MRDovZpQsvnLEvsbJNBzprkzQQ4nIs1T9BLT+tSGta8=";
+  };
+
+  preBuild =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
+    in
+    ''
+      ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
+      makeFlagsArray+=(LDLIBS="-lX11 -lxcb -lXau -lXdmcp" CC=$CC)
+    '';
+
+  inherit patches;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libX11
+    libXau
+    libXdmcp
+  ]
+  ++ extraLibs;
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    homepage = "https://tools.suckless.org/slstatus/";
+    description = "Status monitor for window managers that use WM_NAME like dwm";
+    license = licenses.isc;
+    maintainers = with maintainers; [
+      oxzi
+      qusic
+    ];
+    platforms = platforms.linux;
+    mainProgram = "slstatus";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae506332a7d0..2f2d8a644442 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4256,8 +4256,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_12;
   };
 
-  slstatus = callPackage ../applications/misc/slstatus { };
-
   smpq = callPackage ../by-name/sm/smpq/package.nix {
     stormlib = stormlib.overrideAttrs (old: {
       version = "9.22";

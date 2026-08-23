From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dvtm: migrate to by-name
Date: Sun, 23 Aug 2026 15:36:07 +0000
Message-ID: <555779.patch.cef0d782c7a8@nixpkgs.nixlore.dev>
In-Reply-To: <555779@nixpkgs.nixlore.dev>
References: <555779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555779/commits/cef0d782c7a822b9b300b628fbe9c139088adeec
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvtm/package.nix | 67 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/dvtm/default.nix | 64 ------------------------------
 pkgs/top-level/all-packages.nix  |  6 ---
 3 files changed, 67 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/dv/dvtm/package.nix
 delete mode 100644 pkgs/tools/misc/dvtm/default.nix

diff --git a/pkgs/by-name/dv/dvtm/package.nix b/pkgs/by-name/dv/dvtm/package.nix
new file mode 100644
index 000000000000..a38d764a0832
--- /dev/null
+++ b/pkgs/by-name/dv/dvtm/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+  # if you prefer a custom config, write the config.h in dvtm.config.h
+  # and enable
+  # customConfig = builtins.readFile ./dvtm.config.h;
+  customConfig ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dvtm";
+  version = "0.15";
+
+  src = fetchurl {
+    url = "https://www.brain-dump.org/projects/dvtm/dvtm-${finalAttrs.version}.tar.gz";
+    hash = "sha256-jyAVwF4q2C8SrkzxKzY9NPUnpLvIw2lmfyOeRULh5RA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # https://github.com/martanne/dvtm/pull/69
+    # Use self-pipe instead of signal blocking fixes issues on darwin.
+    (fetchurl {
+      url = "https://github.com/martanne/dvtm/commit/1f1ed664d64603f3f1ce1388571227dc723901b2.patch";
+      hash = "sha256-LWMWFLOX95Nl0zflSdD3Z3JU3+fZ0e6Rwh/uyUZHfrE=";
+    })
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    CFLAGS = "-D_DARWIN_C_SOURCE";
+  };
+
+  postPatch = lib.optionalString (customConfig != null) ''
+    cp ${builtins.toFile "config.h" customConfig} ./config.h
+  '';
+
+  nativeBuildInputs = [ ncurses ];
+  buildInputs = [ ncurses ];
+
+  # 'tic' does not reliably create the target directory, so we make it first
+  preInstall = ''
+    mkdir -p $out/share/terminfo
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "TERMINFO=$(out)/share/terminfo"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    description = "Dynamic virtual terminal manager";
+    homepage = "https://www.brain-dump.org/projects/dvtm";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "dvtm";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/misc/dvtm/default.nix b/pkgs/tools/misc/dvtm/default.nix
deleted file mode 100644
index 1ce9ed020a63..000000000000
--- a/pkgs/tools/misc/dvtm/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-  customConfig ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dvtm";
-  version = "0.15";
-
-  src = fetchurl {
-    url = "https://www.brain-dump.org/projects/dvtm/dvtm-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jyAVwF4q2C8SrkzxKzY9NPUnpLvIw2lmfyOeRULh5RA=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  patches = [
-    # https://github.com/martanne/dvtm/pull/69
-    # Use self-pipe instead of signal blocking fixes issues on darwin.
-    (fetchurl {
-      url = "https://github.com/martanne/dvtm/commit/1f1ed664d64603f3f1ce1388571227dc723901b2.patch";
-      hash = "sha256-LWMWFLOX95Nl0zflSdD3Z3JU3+fZ0e6Rwh/uyUZHfrE=";
-    })
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    CFLAGS = "-D_DARWIN_C_SOURCE";
-  };
-
-  postPatch = lib.optionalString (customConfig != null) ''
-    cp ${builtins.toFile "config.h" customConfig} ./config.h
-  '';
-
-  nativeBuildInputs = [ ncurses ];
-  buildInputs = [ ncurses ];
-
-  # 'tic' does not reliably create the target directory, so we make it first
-  preInstall = ''
-    mkdir -p $out/share/terminfo
-  '';
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "TERMINFO=$(out)/share/terminfo"
-  ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = {
-    description = "Dynamic virtual terminal manager";
-    homepage = "https://www.brain-dump.org/projects/dvtm";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "dvtm";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32720517f02e..095bd4ba1830 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1814,12 +1814,6 @@ with pkgs;
     dubCheckHook
     ;
 
-  dvtm = callPackage ../tools/misc/dvtm {
-    # if you prefer a custom config, write the config.h in dvtm.config.h
-    # and enable
-    # customConfig = builtins.readFile ./dvtm.config.h;
-  };
-
   rocmPackages = recurseIntoAttrs (callPackage ../development/rocm-modules { });
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };

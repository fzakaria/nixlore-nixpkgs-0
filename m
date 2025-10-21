From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] mbrola{-voices}: move to by-name/
Date: Tue, 21 Oct 2025 00:10:33 +0000
Message-ID: <454032.patch.89d1c448c152@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/89d1c448c15200fa772aeef5aa6bb182474201f3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mbrola/default.nix | 60 ----------------------
 pkgs/applications/audio/mbrola/voices.nix  | 50 ------------------
 pkgs/by-name/mb/mbrola-voices/package.nix  | 50 ++++++++++++++++++
 pkgs/by-name/mb/mbrola/package.nix         | 60 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 --
 5 files changed, 110 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/applications/audio/mbrola/default.nix
 delete mode 100644 pkgs/applications/audio/mbrola/voices.nix
 create mode 100644 pkgs/by-name/mb/mbrola-voices/package.nix
 create mode 100644 pkgs/by-name/mb/mbrola/package.nix

diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
deleted file mode 100644
index e025827fed7a..000000000000
--- a/pkgs/applications/audio/mbrola/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  runCommandLocal,
-  mbrola-voices,
-}:
-
-let
-  pname = "mbrola";
-  version = "3.3-unstable-2024-01-29";
-
-  meta = with lib; {
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ davidak ];
-    platforms = platforms.all;
-    description = "Speech synthesizer based on the concatenation of diphones";
-    homepage = "https://github.com/numediart/MBROLA";
-  };
-
-  bin = stdenv.mkDerivation {
-    pname = "${pname}-bin";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "numediart";
-      repo = "MBROLA";
-      rev = "bf17e9e1416a647979ac683657a536e8ca5d880e";
-      hash = "sha256-ZjCl1gx/6sGtpXAYO4sAh6dutjwzClQ7kZoq0WaaBlU=";
-    };
-
-    # required for cross compilation
-    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-    env = lib.optionalAttrs stdenv.cc.isGNU {
-      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-    };
-
-    installPhase = ''
-      runHook preInstall
-      install -D Bin/mbrola $out/bin/mbrola
-      rm -rf $out/share/mbrola/voices/*
-      runHook postInstall
-    '';
-
-    meta = meta // {
-      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
-    };
-  };
-
-in
-runCommandLocal "${pname}-${version}"
-  {
-    inherit pname version meta;
-  }
-  ''
-    mkdir -p "$out/share/mbrola"
-    ln -s '${mbrola-voices}/data' "$out/share/mbrola/voices"
-    ln -s '${bin}/bin' "$out/"
-  ''
diff --git a/pkgs/applications/audio/mbrola/voices.nix b/pkgs/applications/audio/mbrola/voices.nix
deleted file mode 100644
index df4521acd609..000000000000
--- a/pkgs/applications/audio/mbrola/voices.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  mbrola,
-  languages ? [ ],
-}:
-
-let
-  src = fetchFromGitHub {
-    owner = "numediart";
-    repo = "MBROLA-voices";
-    rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";
-    hash = "sha256-QBUggnde5iNeCESzxE0btVVTDOxc3Kdk483mdGUXHvA=";
-  };
-
-  meta = {
-    description = "Speech synthesizer based on the concatenation of diphones (voice files)";
-    homepage = "https://github.com/numediart/MBROLA-voices";
-    license = mbrola.meta.license;
-  };
-in
-
-if (languages == [ ]) then
-  src // { inherit meta; }
-else
-  stdenv.mkDerivation {
-    pname = "mbrola-voices";
-    version = "0-unstable-2020-03-30";
-
-    inherit src;
-
-    postPatch = ''
-      shopt -s extglob
-      pushd data
-      rm -rfv !(${lib.concatStringsSep "|" languages})
-      popd
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir $out
-      cp -R data $out/
-
-      runHook postInstall
-    '';
-
-    inherit meta;
-  }
diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix
new file mode 100644
index 000000000000..df4521acd609
--- /dev/null
+++ b/pkgs/by-name/mb/mbrola-voices/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mbrola,
+  languages ? [ ],
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "numediart";
+    repo = "MBROLA-voices";
+    rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";
+    hash = "sha256-QBUggnde5iNeCESzxE0btVVTDOxc3Kdk483mdGUXHvA=";
+  };
+
+  meta = {
+    description = "Speech synthesizer based on the concatenation of diphones (voice files)";
+    homepage = "https://github.com/numediart/MBROLA-voices";
+    license = mbrola.meta.license;
+  };
+in
+
+if (languages == [ ]) then
+  src // { inherit meta; }
+else
+  stdenv.mkDerivation {
+    pname = "mbrola-voices";
+    version = "0-unstable-2020-03-30";
+
+    inherit src;
+
+    postPatch = ''
+      shopt -s extglob
+      pushd data
+      rm -rfv !(${lib.concatStringsSep "|" languages})
+      popd
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+      cp -R data $out/
+
+      runHook postInstall
+    '';
+
+    inherit meta;
+  }
diff --git a/pkgs/by-name/mb/mbrola/package.nix b/pkgs/by-name/mb/mbrola/package.nix
new file mode 100644
index 000000000000..e025827fed7a
--- /dev/null
+++ b/pkgs/by-name/mb/mbrola/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  runCommandLocal,
+  mbrola-voices,
+}:
+
+let
+  pname = "mbrola";
+  version = "3.3-unstable-2024-01-29";
+
+  meta = with lib; {
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ davidak ];
+    platforms = platforms.all;
+    description = "Speech synthesizer based on the concatenation of diphones";
+    homepage = "https://github.com/numediart/MBROLA";
+  };
+
+  bin = stdenv.mkDerivation {
+    pname = "${pname}-bin";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "numediart";
+      repo = "MBROLA";
+      rev = "bf17e9e1416a647979ac683657a536e8ca5d880e";
+      hash = "sha256-ZjCl1gx/6sGtpXAYO4sAh6dutjwzClQ7kZoq0WaaBlU=";
+    };
+
+    # required for cross compilation
+    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+    env = lib.optionalAttrs stdenv.cc.isGNU {
+      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      install -D Bin/mbrola $out/bin/mbrola
+      rm -rf $out/share/mbrola/voices/*
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
+    };
+  };
+
+in
+runCommandLocal "${pname}-${version}"
+  {
+    inherit pname version meta;
+  }
+  ''
+    mkdir -p "$out/share/mbrola"
+    ln -s '${mbrola-voices}/data' "$out/share/mbrola/voices"
+    ln -s '${bin}/bin' "$out/"
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 214bea99b2ff..2f5ec60f0304 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11774,10 +11774,6 @@ with pkgs;
     python3Packages.callPackage ../applications/networking/instant-messengers/matrix-commander
       { };
 
-  mbrola = callPackage ../applications/audio/mbrola { };
-
-  mbrola-voices = callPackage ../applications/audio/mbrola/voices.nix { };
-
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 

From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] hsphfpd: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:52 +0000
Message-ID: <491903.patch.478dd13b510e@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/478dd13b510eb5c2ae77cfa92476d6459ac7f14e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/hs/hsphfpd/package.nix | 56 +++++++++++++++++++++++++++++
 pkgs/servers/pulseaudio/hsphfpd.nix | 56 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/hs/hsphfpd/package.nix
 delete mode 100644 pkgs/servers/pulseaudio/hsphfpd.nix

diff --git a/pkgs/by-name/hs/hsphfpd/package.nix b/pkgs/by-name/hs/hsphfpd/package.nix
new file mode 100644
index 000000000000..86780cab2c4e
--- /dev/null
+++ b/pkgs/by-name/hs/hsphfpd/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  perlPackages,
+}:
+
+let
+  perlLibs = with perlPackages; [
+    NetDBus
+    XMLTwig
+    XMLParser
+  ];
+in
+stdenv.mkDerivation {
+  pname = "hsphfpd";
+  version = "2020-12-05";
+
+  src = fetchFromGitHub {
+    owner = "pali";
+    repo = "hsphfpd-prototype";
+    rev = "d294d064879591e9570ca3f444fa3eee2f269df8";
+    sha256 = "0pm5rbsfrm04hnifzdmsyz17rjk8h9h6d19jaikjc5y36z03xf1c";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ perlPackages.perl ];
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/dbus-1/system.d
+    cp org.hsphfpd.conf $out/share/dbus-1/system.d
+
+    mkdir -p $out/bin
+    cp *.pl $out/bin
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for f in $out/bin/*.pl; do
+      wrapProgram "$f" --set PERL5LIB "${perlPackages.makePerlPath perlLibs}"
+    done
+  '';
+
+  meta = {
+    description = "Bluetooth HSP/HFP daemon";
+    homepage = "https://github.com/pali/hsphfpd-prototype";
+    license = lib.licenses.artistic1;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/pulseaudio/hsphfpd.nix b/pkgs/servers/pulseaudio/hsphfpd.nix
deleted file mode 100644
index 86780cab2c4e..000000000000
--- a/pkgs/servers/pulseaudio/hsphfpd.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  perlPackages,
-}:
-
-let
-  perlLibs = with perlPackages; [
-    NetDBus
-    XMLTwig
-    XMLParser
-  ];
-in
-stdenv.mkDerivation {
-  pname = "hsphfpd";
-  version = "2020-12-05";
-
-  src = fetchFromGitHub {
-    owner = "pali";
-    repo = "hsphfpd-prototype";
-    rev = "d294d064879591e9570ca3f444fa3eee2f269df8";
-    sha256 = "0pm5rbsfrm04hnifzdmsyz17rjk8h9h6d19jaikjc5y36z03xf1c";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perlPackages.perl ];
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/dbus-1/system.d
-    cp org.hsphfpd.conf $out/share/dbus-1/system.d
-
-    mkdir -p $out/bin
-    cp *.pl $out/bin
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    for f in $out/bin/*.pl; do
-      wrapProgram "$f" --set PERL5LIB "${perlPackages.makePerlPath perlLibs}"
-    done
-  '';
-
-  meta = {
-    description = "Bluetooth HSP/HFP daemon";
-    homepage = "https://github.com/pali/hsphfpd-prototype";
-    license = lib.licenses.artistic1;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a06ac7dfb7a..eb0179321a1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8320,8 +8320,6 @@ with pkgs;
 
   # PulseAudio daemons
 
-  hsphfpd = callPackage ../servers/pulseaudio/hsphfpd.nix { };
-
   qpaeq = libsForQt5.callPackage ../servers/pulseaudio/qpaeq.nix { };
 
   pulseaudioFull = pulseaudio.override {

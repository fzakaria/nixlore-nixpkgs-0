From: "Brandon Talbot" <bjtal91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Flux Keyboard software Polymath to nixpkgs
Date: Sat, 28 Feb 2026 05:17:07 +0000
Message-ID: <495097.patch.06bc106eca9b@nixpkgs.nixlore.dev>
In-Reply-To: <495097@nixpkgs.nixlore.dev>
References: <495097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495097/commits/06bc106eca9ba0ee289d1cd5831ef2176c33cf70
X-GitHub-Login: DarkJaguar91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  6 ++
 pkgs/by-name/pl/polymath/package.nix | 93 ++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/pl/polymath/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 30d0d618f687..e03769015102 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5935,6 +5935,12 @@
     github = "dariof4";
     githubId = 9992814;
   };
+  darkjaguar91 = {
+    name = "Brandon Talbot";
+    email = "bjtal91@gmail.com";
+    github = "DarkJaguar91";
+    githubId = 3388903;
+  };
   darkalex = {
     email = "alex.j.tusa@gmail.com";
     github = "Dark-Alex-17";
diff --git a/pkgs/by-name/pl/polymath/package.nix b/pkgs/by-name/pl/polymath/package.nix
new file mode 100644
index 000000000000..2eff4cf9d084
--- /dev/null
+++ b/pkgs/by-name/pl/polymath/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+
+  atk,
+  coreutils,
+  glib,
+  gnugrep,
+  libayatana-appindicator,
+  libusb1,
+  mpv,
+  ...
+}:
+let
+  arch =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "amd64"
+    else
+      throw "Unsupported system ${stdenv.hostPlatform.system} ";
+in
+stdenv.mkDerivation rec {
+  pname = "polymath";
+  version = "1.4.0.7";
+
+  src = fetchurl {
+    url = "https://fluxkeyboard.com/updates/polymath/linux/deb/polymath_${version}_amd64.deb";
+    sha256 = "1182c14ddf6bd2cdc1c66e06cbcc1b08d4b4772b972c8d63b7aada4b3acfff4d";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    atk
+    glib
+    libayatana-appindicator
+    libusb1
+    mpv
+  ];
+
+  dontBuild = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    mkdir deb
+    dpkg-deb -x $src ./deb
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv deb/usr/* $out/
+    rmdir deb/usr
+    mv deb/* $out/
+
+    # patch launch binary
+    makeWrapper $out/opt/polymath/polymath $out/bin/polymath \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+          ]
+        }
+
+    # Fix Paths in Desktop file
+    sed -i -e "s|Exec=.*|Exec=$out/bin/polymath|g" $out/share/applications/polymath.desktop
+    sed -i -e "s|Icon=.*|Icon=$out/share/pixmaps/polymath.png|g" $out/share/applications/polymath.desktop
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Flux Keyboard Software: Polymath";
+    homepage = "https://fluxkeyboard.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      darkjaguar91
+    ];
+    platforms = lib.platforms.linux;
+  };
+}

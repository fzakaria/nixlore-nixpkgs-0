From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/44] i3lock-fancy: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:20 +0000
Message-ID: <491803.patch.99b3b04f3833@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/99b3b04f38331be1aa8a54c90d7038a6a04ae05a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/lock-fancy.nix         | 80 -------------------
 pkgs/by-name/i3/i3lock-fancy/package.nix      | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 80 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/lock-fancy.nix
 create mode 100644 pkgs/by-name/i3/i3lock-fancy/package.nix

diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
deleted file mode 100644
index a84feedfe2a7..000000000000
--- a/pkgs/applications/window-managers/i3/lock-fancy.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  coreutils,
-  fetchFromGitHub,
-  fontconfig,
-  gawk,
-  getopt,
-  i3lock-color,
-  imagemagick,
-  installShellFiles,
-  lib,
-  makeWrapper,
-  scrot,
-  stdenv,
-
-  screenshotCommand ? "",
-}:
-
-stdenv.mkDerivation {
-  pname = "i3lock-fancy";
-  version = "unstable-2023-04-28";
-
-  src = fetchFromGitHub {
-    owner = "meskarune";
-    repo = "i3lock-fancy";
-    rev = "55f5c30071403faf5ae4363a54b6d1f63876d5ce";
-    hash = "sha256-ISymKlxLE4/ChDiyjnavFx4T5hEVI62cCxYLWrWiHrg=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  postPatch = ''
-    sed -i i3lock-fancy \
-      -e 's|icon="/usr/share/i3lock-fancy/icons/lockdark.png"|icon="'$out'/share/i3lock-fancy/icons/lockdark.png"|' \
-      -e 's|icon="/usr/share/i3lock-fancy/icons/lock.png"|icon="'$out'/share/i3lock-fancy/icons/lock.png"|'
-    rm Makefile
-  ''
-  + lib.optionalString (screenshotCommand != "") ''
-    sed -i i3lock-fancy \
-      -e "s|shot=(import -silent -window root)|shot=(${screenshotCommand})|";
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/i3lock-fancy/icons
-    cp i3lock-fancy $out/bin/i3lock-fancy
-    ln -s $out/bin/i3lock-fancy $out/bin/i3lock
-    cp icons/lock*.png $out/share/i3lock-fancy/icons
-    installManPage doc/i3lock-fancy.1
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/i3lock-fancy \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          fontconfig
-          gawk
-          getopt
-          i3lock-color
-          imagemagick
-          scrot
-        ]
-      }
-  '';
-
-  meta = {
-    description = "Bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text";
-    homepage = "https://github.com/meskarune/i3lock-fancy";
-    maintainers = [ lib.maintainers.reedrw ];
-    mainProgram = "i3lock-fancy";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3lock-fancy/package.nix b/pkgs/by-name/i3/i3lock-fancy/package.nix
new file mode 100644
index 000000000000..a84feedfe2a7
--- /dev/null
+++ b/pkgs/by-name/i3/i3lock-fancy/package.nix
@@ -0,0 +1,80 @@
+{
+  coreutils,
+  fetchFromGitHub,
+  fontconfig,
+  gawk,
+  getopt,
+  i3lock-color,
+  imagemagick,
+  installShellFiles,
+  lib,
+  makeWrapper,
+  scrot,
+  stdenv,
+
+  screenshotCommand ? "",
+}:
+
+stdenv.mkDerivation {
+  pname = "i3lock-fancy";
+  version = "unstable-2023-04-28";
+
+  src = fetchFromGitHub {
+    owner = "meskarune";
+    repo = "i3lock-fancy";
+    rev = "55f5c30071403faf5ae4363a54b6d1f63876d5ce";
+    hash = "sha256-ISymKlxLE4/ChDiyjnavFx4T5hEVI62cCxYLWrWiHrg=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  postPatch = ''
+    sed -i i3lock-fancy \
+      -e 's|icon="/usr/share/i3lock-fancy/icons/lockdark.png"|icon="'$out'/share/i3lock-fancy/icons/lockdark.png"|' \
+      -e 's|icon="/usr/share/i3lock-fancy/icons/lock.png"|icon="'$out'/share/i3lock-fancy/icons/lock.png"|'
+    rm Makefile
+  ''
+  + lib.optionalString (screenshotCommand != "") ''
+    sed -i i3lock-fancy \
+      -e "s|shot=(import -silent -window root)|shot=(${screenshotCommand})|";
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/i3lock-fancy/icons
+    cp i3lock-fancy $out/bin/i3lock-fancy
+    ln -s $out/bin/i3lock-fancy $out/bin/i3lock
+    cp icons/lock*.png $out/share/i3lock-fancy/icons
+    installManPage doc/i3lock-fancy.1
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/i3lock-fancy \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          fontconfig
+          gawk
+          getopt
+          i3lock-color
+          imagemagick
+          scrot
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text";
+    homepage = "https://github.com/meskarune/i3lock-fancy";
+    maintainers = [ lib.maintainers.reedrw ];
+    mainProgram = "i3lock-fancy";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc55b72aab80..f431d0b17fd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3lock-fancy = callPackage ../applications/window-managers/i3/lock-fancy.nix { };
-
   i3lock-fancy-rapid = callPackage ../applications/window-managers/i3/lock-fancy-rapid.nix { };
 
   i3status = callPackage ../applications/window-managers/i3/status.nix { };

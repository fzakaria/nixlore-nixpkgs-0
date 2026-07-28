From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq2: make Java classpath deterministic
Date: Tue, 28 Jul 2026 13:11:54 +0000
Message-ID: <546683.patch.d9497f054c7a@nixpkgs.nixlore.dev>
In-Reply-To: <546683@nixpkgs.nixlore.dev>
References: <546683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546683/commits/d9497f054c7aa05b05b1be14b04f74537449c4fa
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisq2/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index f89528aab771..249202723b21 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -13,6 +13,8 @@
   zip,
   gnupg,
   coreutils,
+  gnugrep,
+  gnused,
 
   # Used by the bundled webcam-app
   libv4l,
@@ -28,12 +30,18 @@ let
 
   jdk = zulu25.override { enableJavaFX = true; };
 
+  argumentFile = builtins.toFile "app.args" ''
+    -Djpackage.app-version=${version}
+    -classpath
+    @out@/lib/app/desktop-app-launcher.jar:@classpath@
+  '';
+
   bisq-launcher =
     args:
     writeShellScript "bisq-launcher" ''
       rm -fR $HOME/.local/share/Bisq2/tor
 
-      exec "${lib.getExe jdk}" -Djpackage.app-version=@version@ -classpath @out@/lib/app/desktop-app-launcher.jar:@out@/lib/app/* ${args} bisq.desktop_app_launcher.DesktopAppLauncher "$@"
+      exec "${lib.getExe jdk}" @@out@/lib/app.args ${args} bisq.desktop_app_launcher.DesktopAppLauncher "$@"
     '';
 
   # A given release will be signed by either Alejandro Garcia or Henrik Jannsen
@@ -104,6 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     zip
     gnupg
+    gnugrep
+    gnused
   ];
 
   desktopItems = [
@@ -151,6 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib $out/bin
     cp -r opt/bisq2/lib/app $out/lib
 
+    export classpath=$(ls -1 $out/lib/app/ | grep -v desktop-app-launcher.jar | sort | sed -e 's/^/@out@\/lib\/app\//g' | tr '\n' ':')
+    cp -L ${argumentFile} $out/lib/app.args
+    substituteAllInPlace $out/lib/app.args
+
     install -D -m 777 ${bisq-launcher ""} $out/bin/bisq2
     substituteAllInPlace $out/bin/bisq2
     wrapProgram $out/bin/bisq2 --prefix PATH : ${binPath} --prefix LD_LIBRARY_PATH : ${libraryPath}

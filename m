From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: drop unused libmatthew_java and dbus_java
Date: Tue, 06 Oct 2026 12:31:59 +0000
Message-ID: <570862.patch.54affa1b33e6@nixpkgs.nixlore.dev>
In-Reply-To: <570862@nixpkgs.nixlore.dev>
References: <570862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570862/commits/54affa1b33e6810fc5a12acfa02d19eff99efb88
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 980b8c92e48e..812448b4fa7f 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -5,9 +5,7 @@
   makeWrapper,
   gradle_9,
   openjdk25_headless,
-  libmatthew_java,
   dbus,
-  dbus_java,
   callPackage,
   versionCheckHook,
   signal-cli,
@@ -37,9 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    libmatthew_java
     dbus
-    dbus_java
   ];
 
   mitmCache = gradle.fetchDeps {
@@ -81,8 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${openjdk25_headless}/bin/java $out/bin/signal-cli \
       --set JAVA_HOME "${openjdk25_headless}" \
       --add-flags "--enable-native-access=ALL-UNNAMED" \
-      --add-flags "-classpath '$out/lib/*:${libmatthew_java}/lib/jni'" \
-      --add-flags "-Djava.library.path=$out/lib:${libmatthew_java}/lib/jni:${dbus_java}/share/java/dbus" \
+      --add-flags "-classpath '$out/lib/*'" \
+      --add-flags "-Djava.library.path=$out/lib" \
       --add-flags "org.asamk.signal.Main"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''

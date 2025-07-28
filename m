From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] journald-notify-nu: use pure Nu scripts with writeNuBin
Date: Mon, 28 Jul 2025 14:07:15 +0000
Message-ID: <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
In-Reply-To: <429102@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102/commits/6b3c1c3f5abba3faea0a3229e8035ab491403cef
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace bash wrappers with pure Nu scripts using writers.writeNuBin
- Use PLACEHOLDER substitution technique for correct module paths
- Eliminate circular dependency by copying scripts and using sed
- All executables are now native Nu scripts without bash overhead
---
 .../by-name/jo/journald-notify-nu/package.nix | 42 +++++++++----------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
index 030e32a278cf..5436b9612559 100644
--- a/pkgs/by-name/jo/journald-notify-nu/package.nix
+++ b/pkgs/by-name/jo/journald-notify-nu/package.nix
@@ -5,30 +5,13 @@
   nushell,
   libnotify,
   systemd,
-  writeShellScript,
+  writers,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "journald-notify-nu";
   version = "0.1.0";
 
-  wrapperScripts = {
-    journald-notify-nu = writeShellScript "journald-notify-nu" ''
-      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod main"
-    '';
-
-    journald-notify-monitor = writeShellScript "journald-notify-monitor" ''
-      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod start-monitoring ''${1:-}"
-    '';
-
-    journald-notify-test = writeShellScript "journald-notify-test" ''
-      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod test-notification"
-    '';
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
   src = fetchFromGitHub {
     owner = "wvhulle";
     repo = "journald-notify-nu";
@@ -48,10 +31,23 @@ stdenv.mkDerivation (finalAttrs: {
     # Install the Nu module
     install -Dm644 mod.nu $out/share/journald-notify-nu/mod.nu
 
-    # Create simple shell script wrappers
-    install -Dm755 ${wrapperScripts.journald-notify-nu} $out/bin/journald-notify-nu
-    install -Dm755 ${wrapperScripts.journald-notify-monitor} $out/bin/journald-notify-monitor
-    install -Dm755 ${wrapperScripts.journald-notify-test} $out/bin/journald-notify-test
+    # Create Nu script wrappers by copying and substituting path
+    mkdir -p $out/bin
+
+    cp ${writers.writeNuBin "journald-notify-nu" ''use PLACEHOLDER/share/journald-notify-nu/mod.nu; mod main''}/bin/journald-notify-nu $out/bin/journald-notify-nu
+    sed -i "s|PLACEHOLDER|$out|g" $out/bin/journald-notify-nu
+    chmod +x $out/bin/journald-notify-nu
+
+    cp ${writers.writeNuBin "journald-notify-monitor" ''
+      use PLACEHOLDER/share/journald-notify-nu/mod.nu
+      mod start-monitoring
+    ''}/bin/journald-notify-monitor $out/bin/journald-notify-monitor
+    sed -i "s|PLACEHOLDER|$out|g" $out/bin/journald-notify-monitor
+    chmod +x $out/bin/journald-notify-monitor
+
+    cp ${writers.writeNuBin "journald-notify-test" ''use PLACEHOLDER/share/journald-notify-nu/mod.nu; mod test-notification''}/bin/journald-notify-test $out/bin/journald-notify-test
+    sed -i "s|PLACEHOLDER|$out|g" $out/bin/journald-notify-test
+    chmod +x $out/bin/journald-notify-test
 
     runHook postInstall
   '';

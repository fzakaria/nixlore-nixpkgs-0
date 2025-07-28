From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] journald-notify-nu: simplify package.nix using writeShellScript
Date: Mon, 28 Jul 2025 14:07:14 +0000
Message-ID: <429102.patch.b8abdb55c083@nixpkgs.nixlore.dev>
In-Reply-To: <429102@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102/commits/b8abdb55c08397593977969c0857d8862ebfe30f
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace complex bash heredocs with writeShellScript wrappers
- Break circular dependency by moving scripts to let binding
- Use placeholder "out" for proper path substitution
- Simplify installPhase by removing postInstall
---
 .../by-name/jo/journald-notify-nu/package.nix | 52 ++++++++++---------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
index 28c6cf9bdd4a..030e32a278cf 100644
--- a/pkgs/by-name/jo/journald-notify-nu/package.nix
+++ b/pkgs/by-name/jo/journald-notify-nu/package.nix
@@ -5,13 +5,30 @@
   nushell,
   libnotify,
   systemd,
-  writers,
+  writeShellScript,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
   pname = "journald-notify-nu";
   version = "0.1.0";
 
+  wrapperScripts = {
+    journald-notify-nu = writeShellScript "journald-notify-nu" ''
+      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod main"
+    '';
+
+    journald-notify-monitor = writeShellScript "journald-notify-monitor" ''
+      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod start-monitoring ''${1:-}"
+    '';
+
+    journald-notify-test = writeShellScript "journald-notify-test" ''
+      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod test-notification"
+    '';
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
   src = fetchFromGitHub {
     owner = "wvhulle";
     repo = "journald-notify-nu";
@@ -26,32 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-        runHook preInstall
-
-        # Install the nushell module
-        install -Dm644 mod.nu $out/share/journald-notify-nu/mod.nu
-
-        # Create wrapper scripts
-        mkdir -p $out/bin
-        cat > $out/bin/journald-notify-nu << EOF
-    #!/usr/bin/env -S nu --no-config-file
-    use $out/share/journald-notify-nu/mod.nu; mod main
-    EOF
-        chmod +x $out/bin/journald-notify-nu
+    runHook preInstall
 
-        cat > $out/bin/journald-notify-monitor << EOF
-    #!/usr/bin/env -S nu --no-config-file
-    use $out/share/journald-notify-nu/mod.nu; mod start-monitoring \$env.1?
-    EOF
-        chmod +x $out/bin/journald-notify-monitor
+    # Install the Nu module
+    install -Dm644 mod.nu $out/share/journald-notify-nu/mod.nu
 
-        cat > $out/bin/journald-notify-test << EOF
-    #!/usr/bin/env -S nu --no-config-file
-    use $out/share/journald-notify-nu/mod.nu; mod test-notification
-    EOF
-        chmod +x $out/bin/journald-notify-test
+    # Create simple shell script wrappers
+    install -Dm755 ${wrapperScripts.journald-notify-nu} $out/bin/journald-notify-nu
+    install -Dm755 ${wrapperScripts.journald-notify-monitor} $out/bin/journald-notify-monitor
+    install -Dm755 ${wrapperScripts.journald-notify-test} $out/bin/journald-notify-test
 
-        runHook postInstall
+    runHook postInstall
   '';
 
   meta = {

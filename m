From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] konsole-theme-nu: simplify package.nix using writeShellScript
Date: Mon, 28 Jul 2025 14:07:00 +0000
Message-ID: <429101.patch.e967cf5f8087@nixpkgs.nixlore.dev>
In-Reply-To: <429101@nixpkgs.nixlore.dev>
References: <429101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429101/commits/e967cf5f8087bbd28c8938114f3f6916a8ce3998
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace complex bash heredocs with writeShellScript wrappers
- Break circular dependency by moving scripts to let binding
- Use placeholder "out" for proper path substitution
- Simplify installPhase with cleaner structure
---
 pkgs/by-name/ko/konsole-theme-nu/package.nix | 58 ++++++++++----------
 1 file changed, 30 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ko/konsole-theme-nu/package.nix b/pkgs/by-name/ko/konsole-theme-nu/package.nix
index c8e074b1e6d3..b94c1b06415c 100644
--- a/pkgs/by-name/ko/konsole-theme-nu/package.nix
+++ b/pkgs/by-name/ko/konsole-theme-nu/package.nix
@@ -3,13 +3,30 @@
   stdenv,
   fetchFromGitHub,
   nushell,
-  writers,
+  writeShellScript,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
   pname = "konsole-theme-nu";
   version = "0.1.0";
 
+  wrapperScripts = {
+    konsole-theme-nu = writeShellScript "konsole-theme-nu" ''
+      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod set-konsole-profile ''${1:-}"
+    '';
+
+    list-konsole-profiles = writeShellScript "list-konsole-profiles" ''
+      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod list-konsole-profiles"
+    '';
+
+    get-konsole-profile = writeShellScript "get-konsole-profile" ''
+      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod get-konsole-profile"
+    '';
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
   src = fetchFromGitHub {
     owner = "wvhulle";
     repo = "konsole-theme-nu";
@@ -20,32 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ nushell ];
 
   installPhase = ''
-        runHook preInstall
-
-        # Install the nushell module
-        install -Dm644 mod.nu $out/share/konsole-theme-nu/mod.nu
-
-        # Create wrapper scripts
-        mkdir -p $out/bin
-        cat > $out/bin/konsole-theme-nu << EOF
-    #!/usr/bin/env -S nu --no-config-file
-    use $out/share/konsole-theme-nu/mod.nu; mod set-konsole-profile \$env.1?
-    EOF
-        chmod +x $out/bin/konsole-theme-nu
-
-        cat > $out/bin/list-konsole-profiles << EOF
-    #!/usr/bin/env -S nu --no-config-file
-    use $out/share/konsole-theme-nu/mod.nu; mod list-konsole-profiles
-    EOF
-        chmod +x $out/bin/list-konsole-profiles
-
-        cat > $out/bin/get-konsole-profile << EOF
-    #!/usr/bin/env -S nu --no-config-file
-    use $out/share/konsole-theme-nu/mod.nu; mod get-konsole-profile
-    EOF
-        chmod +x $out/bin/get-konsole-profile
-
-        runHook postInstall
+    runHook preInstall
+
+    # Install the Nu module
+    install -Dm644 mod.nu $out/share/konsole-theme-nu/mod.nu
+
+    # Create simple shell script wrappers
+    install -Dm755 ${wrapperScripts.konsole-theme-nu} $out/bin/konsole-theme-nu
+    install -Dm755 ${wrapperScripts.list-konsole-profiles} $out/bin/list-konsole-profiles
+    install -Dm755 ${wrapperScripts.get-konsole-profile} $out/bin/get-konsole-profile
+
+    runHook postInstall
   '';
 
   meta = {

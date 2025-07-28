From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] konsole-theme-nu, journald-notify-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 13:46:32 +0000
Message-ID: <429095.patch.2de2cb24eb49@nixpkgs.nixlore.dev>
In-Reply-To: <429095@nixpkgs.nixlore.dev>
References: <429095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429095/commits/2de2cb24eb49c5630a6e0d324b91fe96b3620e4b
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 .../by-name/jo/journald-notify-nu/package.nix | 63 ++++++++++---------
 pkgs/by-name/ko/konsole-theme-nu/package.nix  | 52 +++++++--------
 2 files changed, 59 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
index 03b370afec95..0693f1e8425b 100644
--- a/pkgs/by-name/jo/journald-notify-nu/package.nix
+++ b/pkgs/by-name/jo/journald-notify-nu/package.nix
@@ -23,44 +23,47 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ nushell ];
 
-  buildInputs = [ libnotify systemd ];
+  buildInputs = [
+    libnotify
+    systemd
+  ];
 
   installPhase = ''
-    runHook preInstall
+        runHook preInstall
 
-    # Install the nushell module
-    mkdir -p $out/share/journald-notify-nu
-    cp mod.nu $out/share/journald-notify-nu/
+        # Install the nushell module
+        mkdir -p $out/share/journald-notify-nu
+        cp mod.nu $out/share/journald-notify-nu/
 
-    # Install NixOS module
-    mkdir -p $out/share/nixos/modules
-    cp nixos-module.nix $out/share/nixos/modules/journald-notify-nu.nix
+        # Install NixOS module
+        mkdir -p $out/share/nixos/modules
+        cp nixos-module.nix $out/share/nixos/modules/journald-notify-nu.nix
 
-    # Create wrapper scripts for command-line usage
-    mkdir -p $out/bin
+        # Create wrapper scripts for command-line usage
+        mkdir -p $out/bin
 
-    # Main monitoring script
-    cat > $out/bin/journald-notify-nu << EOF
-#!/usr/bin/env bash
-exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod main"
-EOF
-    chmod +x $out/bin/journald-notify-nu
+        # Main monitoring script
+        cat > $out/bin/journald-notify-nu << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod main"
+    EOF
+        chmod +x $out/bin/journald-notify-nu
 
-    # Custom monitoring script
-    cat > $out/bin/journald-notify-monitor << EOF
-#!/usr/bin/env bash
-exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod start-monitoring \$1"
-EOF
-    chmod +x $out/bin/journald-notify-monitor
+        # Custom monitoring script
+        cat > $out/bin/journald-notify-monitor << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod start-monitoring \$1"
+    EOF
+        chmod +x $out/bin/journald-notify-monitor
 
-    # Test notification script
-    cat > $out/bin/journald-notify-test << EOF
-#!/usr/bin/env bash
-exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod test-notification"
-EOF
-    chmod +x $out/bin/journald-notify-test
+        # Test notification script
+        cat > $out/bin/journald-notify-test << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod test-notification"
+    EOF
+        chmod +x $out/bin/journald-notify-test
 
-    runHook postInstall
+        runHook postInstall
   '';
 
   passthru = {
@@ -75,4 +78,4 @@ EOF
     platforms = lib.platforms.linux;
     mainProgram = "journald-notify-nu";
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/by-name/ko/konsole-theme-nu/package.nix b/pkgs/by-name/ko/konsole-theme-nu/package.nix
index 7169d322204f..35dfb51ff6bb 100644
--- a/pkgs/by-name/ko/konsole-theme-nu/package.nix
+++ b/pkgs/by-name/ko/konsole-theme-nu/package.nix
@@ -24,37 +24,37 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   installPhase = ''
-    runHook preInstall
+        runHook preInstall
 
-    # Install the nushell module
-    mkdir -p $out/share/konsole-theme-nu
-    cp mod.nu $out/share/konsole-theme-nu/
+        # Install the nushell module
+        mkdir -p $out/share/konsole-theme-nu
+        cp mod.nu $out/share/konsole-theme-nu/
 
-    # Create wrapper scripts for command-line usage
-    mkdir -p $out/bin
+        # Create wrapper scripts for command-line usage
+        mkdir -p $out/bin
 
-    # Main script
-    cat > $out/bin/konsole-theme-nu << EOF
-#!/usr/bin/env bash
-exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod set-konsole-profile '\$1'"
-EOF
-    chmod +x $out/bin/konsole-theme-nu
+        # Main script
+        cat > $out/bin/konsole-theme-nu << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod set-konsole-profile '\$1'"
+    EOF
+        chmod +x $out/bin/konsole-theme-nu
 
-    # List profiles script
-    cat > $out/bin/list-konsole-profiles << EOF
-#!/usr/bin/env bash
-exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod list-konsole-profiles"
-EOF
-    chmod +x $out/bin/list-konsole-profiles
+        # List profiles script
+        cat > $out/bin/list-konsole-profiles << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod list-konsole-profiles"
+    EOF
+        chmod +x $out/bin/list-konsole-profiles
 
-    # Get current profile script
-    cat > $out/bin/get-konsole-profile << EOF
-#!/usr/bin/env bash
-exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod get-konsole-profile"
-EOF
-    chmod +x $out/bin/get-konsole-profile
+        # Get current profile script
+        cat > $out/bin/get-konsole-profile << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod get-konsole-profile"
+    EOF
+        chmod +x $out/bin/get-konsole-profile
 
-    runHook postInstall
+        runHook postInstall
   '';
 
   meta = {
@@ -65,4 +65,4 @@ EOF
     platforms = lib.platforms.linux;
     mainProgram = "konsole-theme-nu";
   };
-}
\ No newline at end of file
+}

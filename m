From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] konsole-theme-nu: use pure Nu scripts with writeNuBin
Date: Mon, 28 Jul 2025 14:07:01 +0000
Message-ID: <429101.patch.ad72e53f55ae@nixpkgs.nixlore.dev>
In-Reply-To: <429101@nixpkgs.nixlore.dev>
References: <429101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429101/commits/ad72e53f55ae855c6fe5be3bb7dd3a096aadc876
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace bash wrappers with pure Nu scripts using writers.writeNuBin
- Use PLACEHOLDER substitution technique for correct module paths
- Eliminate circular dependency by copying scripts and using sed
- All executables are now native Nu scripts without bash overhead
---
 maintainers/maintainer-list.nix              |  4 +-
 pkgs/by-name/ko/konsole-theme-nu/package.nix | 39 ++++++++------------
 2 files changed, 18 insertions(+), 25 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cdda0c7f8044..261b581c3fd5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27418,10 +27418,10 @@
     githubId = 104238274;
   };
   wvhulle = {
-    email = "wvanhulle@gmail.com";
+    email = "willemvanhulle@protonmail.com";
     github = "wvhulle";
     githubId = 7688680;
-    name = "William Van Hulle";
+    name = "Willem Vanhulle";
   };
   wykurz = {
     email = "wykurz@gmail.com";
diff --git a/pkgs/by-name/ko/konsole-theme-nu/package.nix b/pkgs/by-name/ko/konsole-theme-nu/package.nix
index b94c1b06415c..e5c88c2b3a7e 100644
--- a/pkgs/by-name/ko/konsole-theme-nu/package.nix
+++ b/pkgs/by-name/ko/konsole-theme-nu/package.nix
@@ -3,30 +3,13 @@
   stdenv,
   fetchFromGitHub,
   nushell,
-  writeShellScript,
+  writers,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "konsole-theme-nu";
   version = "0.1.0";
 
-  wrapperScripts = {
-    konsole-theme-nu = writeShellScript "konsole-theme-nu" ''
-      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod set-konsole-profile ''${1:-}"
-    '';
-
-    list-konsole-profiles = writeShellScript "list-konsole-profiles" ''
-      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod list-konsole-profiles"
-    '';
-
-    get-konsole-profile = writeShellScript "get-konsole-profile" ''
-      exec ${nushell}/bin/nu -c "use ${placeholder "out"}/share/${pname}/mod.nu; mod get-konsole-profile"
-    '';
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
   src = fetchFromGitHub {
     owner = "wvhulle";
     repo = "konsole-theme-nu";
@@ -42,10 +25,20 @@ stdenv.mkDerivation (finalAttrs: {
     # Install the Nu module
     install -Dm644 mod.nu $out/share/konsole-theme-nu/mod.nu
 
-    # Create simple shell script wrappers
-    install -Dm755 ${wrapperScripts.konsole-theme-nu} $out/bin/konsole-theme-nu
-    install -Dm755 ${wrapperScripts.list-konsole-profiles} $out/bin/list-konsole-profiles
-    install -Dm755 ${wrapperScripts.get-konsole-profile} $out/bin/get-konsole-profile
+    # Create Nu script wrappers by copying and substituting path
+    mkdir -p $out/bin
+
+    cp ${writers.writeNuBin "konsole-theme-nu" ''use PLACEHOLDER/share/konsole-theme-nu/mod.nu; mod set-konsole-profile''}/bin/konsole-theme-nu $out/bin/konsole-theme-nu
+    sed -i "s|PLACEHOLDER|$out|g" $out/bin/konsole-theme-nu
+    chmod +x $out/bin/konsole-theme-nu
+
+    cp ${writers.writeNuBin "list-konsole-profiles" ''use PLACEHOLDER/share/konsole-theme-nu/mod.nu; mod list-konsole-profiles''}/bin/list-konsole-profiles $out/bin/list-konsole-profiles
+    sed -i "s|PLACEHOLDER|$out|g" $out/bin/list-konsole-profiles
+    chmod +x $out/bin/list-konsole-profiles
+
+    cp ${writers.writeNuBin "get-konsole-profile" ''use PLACEHOLDER/share/konsole-theme-nu/mod.nu; mod get-konsole-profile''}/bin/get-konsole-profile $out/bin/get-konsole-profile
+    sed -i "s|PLACEHOLDER|$out|g" $out/bin/get-konsole-profile
+    chmod +x $out/bin/get-konsole-profile
 
     runHook postInstall
   '';

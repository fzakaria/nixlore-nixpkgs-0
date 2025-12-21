From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] keyd: refactor, add mainProgram
Date: Sun, 21 Dec 2025 03:15:41 +0000
Message-ID: <472863.patch.bb26319b3565@nixpkgs.nixlore.dev>
In-Reply-To: <472863@nixpkgs.nixlore.dev>
References: <472863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472863/commits/bb26319b35659ce8c46ba59e8ba99469f3fb26fd
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyd/package.nix | 44 +++++++++++++++-----------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ke/keyd/package.nix b/pkgs/by-name/ke/keyd/package.nix
index 866c89a8fbfb..0de56f3b3c41 100644
--- a/pkgs/by-name/ke/keyd/package.nix
+++ b/pkgs/by-name/ke/keyd/package.nix
@@ -7,40 +7,40 @@
   python3,
   nixosTests,
 }:
-
 let
   version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "rvaiya";
     repo = "keyd";
-    rev = "v" + version;
+    rev = "v${version}";
     hash = "sha256-l7yjGpicX1ly4UwF7gcOTaaHPRnxVUMwZkH70NDLL5M=";
   };
 
-  pypkgs = python3.pkgs;
-
-  appMap = pypkgs.buildPythonApplication rec {
-    pname = "keyd-application-mapper";
-    inherit version src;
-    format = "other";
+  appMap =
+    let
+      pname = "keyd-application-mapper";
+      pypkgs = python3.pkgs;
+    in
+    pypkgs.buildPythonApplication {
+      inherit pname version src;
+      format = "other";
 
-    postPatch = ''
-      substituteInPlace scripts/${pname} \
-        --replace-fail /bin/sh ${runtimeShell}
-    '';
+      postPatch = ''
+        substituteInPlace scripts/${pname} \
+          --replace-fail /bin/sh ${runtimeShell}
+      '';
 
-    propagatedBuildInputs = with pypkgs; [ xlib ];
+      propagatedBuildInputs = with pypkgs; [ xlib ];
 
-    dontBuild = true;
+      dontBuild = true;
 
-    installPhase = ''
-      install -Dm555 -t $out/bin scripts/${pname}
-    '';
-
-    meta.mainProgram = "keyd-application-mapper";
-  };
+      installPhase = ''
+        install -Dm555 -t $out/bin scripts/${pname}
+      '';
 
+      meta.mainProgram = "keyd-application-mapper";
+    };
 in
 stdenv.mkDerivation {
   pname = "keyd";
@@ -60,9 +60,6 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  # post-2.4.2 may need this to unbreak the test
-  # makeFlags = [ "SOCKET_PATH/run/keyd/keyd.socket" ];
-
   postInstall = ''
     ln -sf ${lib.getExe appMap} $out/bin/${appMap.pname}
     rm -rf $out/etc
@@ -72,6 +69,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Key remapping daemon for Linux";
+    mainProgram = "keyd";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ alfarel ];
     platforms = lib.platforms.linux;

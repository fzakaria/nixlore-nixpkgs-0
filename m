From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: 1.0.3010 -> 1.0.3549
Date: Fri, 02 Jan 2026 18:28:03 +0000
Message-ID: <476325.patch.6794dd20e6a2@nixpkgs.nixlore.dev>
In-Reply-To: <476325@nixpkgs.nixlore.dev>
References: <476325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476325/commits/6794dd20e6a2b62e49175864bc64b894fa9b5741
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengothic/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index 5a4392008424..60750ff5d4d6 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -17,21 +17,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opengothic";
-  version = "1.0.3010";
+  version = "1.0.3549";
 
   src = fetchFromGitHub {
     owner = "Try";
     repo = "OpenGothic";
     tag = "opengothic-v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ELDuyoAZmulMjFFctuCmdKDUMtrbVVndJxIf9Xo82N4=";
+    hash = "sha256-dXKZPfV434HHVPgulZZEKhypR6q+uACgmoNWvNQv92w=";
   };
 
-  outputs = [
-    "dev"
-    "out"
-  ];
-
   nativeBuildInputs = [
     cmake
     glslang
@@ -54,13 +49,18 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-Werror" ""
   '';
 
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
-  ];
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin opengothic/Gothic2Notr
+    install -Dm755 -t $out/lib opengothic/libTempest.so
+
+    runHook postInstall
+  '';
 
   postFixup = ''
     wrapProgram $out/bin/Gothic2Notr \
-      --set LD_PRELOAD "${lib.getLib alsa-lib}/lib/libasound.so.2"
+      --prefix LD_PRELOAD : "${lib.getLib alsa-lib}/lib/libasound.so.2"
   '';
 
   passthru.updateScript = nix-update-script {

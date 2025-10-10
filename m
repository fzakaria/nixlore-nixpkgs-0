From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 03:27:00 +0000
Message-ID: <450538.patch.a034f9a02c8a@nixpkgs.nixlore.dev>
In-Reply-To: <450538@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538/commits/a034f9a02c8ab8a1b3af7c1144c25da63fc60279
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fpattern/package.nix | 30 +++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix
index 9ece75ba435c..5b6a2d537f48 100644
--- a/pkgs/by-name/fp/fpattern/package.nix
+++ b/pkgs/by-name/fp/fpattern/package.nix
@@ -8,25 +8,41 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.9";
   pname = "fpattern";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "Loadmaster";
     repo = "fpattern";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/QvMQCmoocaXfDm3/c3IAPyfZqR6d7IiJ9UoFKZTpVI=";
   };
 
+  buildPhase = ''
+    runHook preBuild
+    $CC $CFLAGS -c *.c
+    $AR rcs libfpattern.a *.o
+    runHook postBuild
+  '';
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/include
-    cp *.c *.h $out/include
+
+    mkdir -p $out/lib
+    cp libfpattern.a $out/lib/
+
+    mkdir -p $dev/include
+    cp *.h $dev/include/
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Loadmaster/fpattern";
     description = "Filename pattern matching library functions for DOS, Windows, and Unix";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hughobrien ];
-    platforms = with platforms; linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hughobrien ];
+    platforms = lib.platforms.unix;
   };
 })

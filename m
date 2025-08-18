From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] urserver: split buildInputs and wrapProgram arguments
Date: Mon, 18 Aug 2025 09:47:42 +0000
Message-ID: <434689.patch.53c11eb78313@nixpkgs.nixlore.dev>
In-Reply-To: <434689@nixpkgs.nixlore.dev>
References: <434689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434689/commits/53c11eb78313f277934f4cf9a74d960467500077
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urserver/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
index 2e6c8a229603..2788afed5cef 100644
--- a/pkgs/by-name/ur/urserver/package.nix
+++ b/pkgs/by-name/ur/urserver/package.nix
@@ -23,16 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-    bluez
-    libX11
-    libXtst
-  ];
+  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
 
   installPhase = ''
     install -m755 -D urserver $out/bin/urserver
-    wrapProgram $out/bin/urserver --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
+    wrapProgram $out/bin/urserver --prefix LD_LIBRARY_PATH : "${
+      lib.makeLibraryPath [
+        libX11
+        libXtst
+        bluez
+      ]
+    }"
     cp -r remotes $out/bin/remotes
     cp -r manager $out/bin/manager
   '';

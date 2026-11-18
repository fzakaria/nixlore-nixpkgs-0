From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f3d: unbreak darwin build
Date: Wed, 18 Nov 2026 20:36:17 +0000
Message-ID: <590036.r5964629367@nixpkgs.nixlore.dev>
In-Reply-To: <590036@nixpkgs.nixlore.dev>
References: <590036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590036#pullrequestreview-5964629367
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It builds, but the install layout isn't right: the .app sits in $out with no bin/f3d, so mainProgram, nix run and lib.getExe break.

With the following changes the .app is in the right place and the bin/f3d launches correctly, both with proper dock icon:
```diff
diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index f4726f8103ae..411a8d8914c6 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -10,6 +10,7 @@
   help2man,
   libxcb,
   libxt,
+  makeWrapper,
   onetbb,
   opencascade-occt,
   openusd,
@@ -45,7 +46,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isElf [
     # https://github.com/f3d-app/f3d/pull/1217
     autoPatchelfHook
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   buildInputs = [
     assimp
@@ -85,11 +87,17 @@ stdenv.mkDerivation rec {
     "-DF3D_PLUGIN_BUILD_USD=ON"
   ];
 
-  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    substituteInPlace $out/share/thumbnailers/f3d-plugin-*.thumbnailer \
-      --replace-fail "TryExec=f3d" "TryExec=$out/bin/f3d" \
-      --replace-fail "Exec=f3d" "Exec=$out/bin/f3d"
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications $out/bin
+      mv $out/f3d.app $out/Applications/
+      makeWrapper $out/Applications/f3d.app/Contents/MacOS/f3d $out/bin/f3d
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      substituteInPlace $out/share/thumbnailers/f3d-plugin-*.thumbnailer \
+        --replace-fail "TryExec=f3d" "TryExec=$out/bin/f3d" \
+        --replace-fail "Exec=f3d" "Exec=$out/bin/f3d"
+    '';
 
   meta = {
     description = "Fast and minimalist 3D viewer using VTK";
```

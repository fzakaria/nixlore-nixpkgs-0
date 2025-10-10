From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 04:18:53 +0000
Message-ID: <450547.patch.61d87e1a3e5e@nixpkgs.nixlore.dev>
In-Reply-To: <450547@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547/commits/61d87e1a3e5e0584ed5f05582edb685e81188e27
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallout2-ce/package.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
index 202060bdd73d..444d80559422 100644
--- a/pkgs/by-name/fa/fallout2-ce/package.nix
+++ b/pkgs/by-name/fa/fallout2-ce/package.nix
@@ -42,6 +42,9 @@ let
 
     exec @out@/libexec/fallout2-ce "$@"
   '';
+
+  osx_arch =
+    if stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin then "arm64" else "x86_64";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,22 +73,40 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  cmakeFlags = [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_ARCHITECTURES=${osx_arch}"
+  ];
+
   hardeningDisable = [ "format" ];
 
   postPatch = ''
     substituteInPlace third_party/fpattern/CMakeLists.txt \
       --replace-fail "FetchContent_Populate" "#FetchContent_Populate" \
       --replace-fail "\''${fpattern_SOURCE_DIR}" "${fpattern}/include"
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "add_subdirectory(\"third_party/sdl2\")" "find_package(SDL2 REQUIRED)" \
+      --replace-fail "add_subdirectory(\"third_party/zlib\")" "find_package(ZLIB REQUIRED)"
   '';
 
   installPhase = ''
     runHook preInstall
 
+    runHook postInstallLinux
+    runHook postInstallDarwin
+  '';
+
+  postInstallLinux = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -D fallout2-ce $out/libexec/fallout2-ce
     install -D ${launcher} $out/bin/fallout2-ce
     substituteInPlace $out/bin/fallout2-ce --subst-var out
+  '';
 
-    runHook postInstall
+  postInstallDarwin = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications/Fallout2-CE
+    cp -r "Fallout II Community Edition.app" "$out/Applications/Fallout2-CE/Fallout II Community Edition.app"
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -102,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
       hughobrien
       iedame
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "fallout2-ce";
   };
 })

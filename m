From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fallout-ce: add darwin support
Date: Fri, 10 Oct 2025 04:18:52 +0000
Message-ID: <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
In-Reply-To: <450547@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547/commits/7dbf768c9048064b03a007bbd82514f30c083725
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallout-ce/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
index ea5bdbe4dc82..1d0bb39049d6 100644
--- a/pkgs/by-name/fa/fallout-ce/package.nix
+++ b/pkgs/by-name/fa/fallout-ce/package.nix
@@ -41,6 +41,9 @@ let
 
     exec @out@/libexec/fallout-ce "$@"
   '';
+
+  osx_arch =
+    if stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin then "arm64" else "x86_64";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,22 +69,39 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ SDL2 ];
 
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
+      --replace-fail "add_subdirectory(\"third_party/sdl2\")" "find_package(SDL2 REQUIRED)"
   '';
 
   installPhase = ''
     runHook preInstall
 
+    runHook postInstallLinux
+    runHook postInstallDarwin
+  '';
+
+  postInstallLinux = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -D fallout-ce $out/libexec/fallout-ce
     install -D ${launcher} $out/bin/fallout-ce
     substituteInPlace $out/bin/fallout-ce --subst-var out
+  '';
 
-    runHook postInstall
+  postInstallDarwin = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications/Fallout-CE
+    cp -r "Fallout Community Edition.app" "$out/Applications/Fallout-CE/Fallout Community Edition.app"
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -98,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
       hughobrien
       iedame
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "fallout-ce";
   };
 })

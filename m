From: "Gerd Flaig" <gefla@pond.sub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiiuse: Move lib to expected output path
Date: Sun, 17 May 2026 21:44:05 +0000
Message-ID: <521383.patch.73468e850213@nixpkgs.nixlore.dev>
In-Reply-To: <521383@nixpkgs.nixlore.dev>
References: <521383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521383/commits/73468e850213cbc879b5283d1b5a071f9aa01a6c
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiuse/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index 5556baf4d765..2d1e5b00a4c7 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -46,6 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
 
+  # On Darwin (and Windows), upstream's CMakeLists.txt forcibly overrides
+  # CMAKE_INSTALL_LIBDIR to "lib", ignoring the value passed by the cmake
+  # setup hook, so the libraries end up in $out/lib instead of $lib/lib.
+  # Move them into the lib output manually.
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $lib/lib
+    mv $out/lib/libwiiuse* $lib/lib/
+  '';
+
   meta = {
     description = "Feature complete cross-platform Wii Remote access library";
     mainProgram = "wiiuseexample";

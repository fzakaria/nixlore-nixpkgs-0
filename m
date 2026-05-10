From: "Phillip Susemiehl" <psusemiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiiuse: move lib to lib output in darwin
Date: Sun, 10 May 2026 15:37:05 +0000
Message-ID: <518728.patch.aed34419de4a@nixpkgs.nixlore.dev>
In-Reply-To: <518728@nixpkgs.nixlore.dev>
References: <518728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518728/commits/aed34419de4a09ac9628ae23e4a6fa4946a3d375
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiuse/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index 5556baf4d765..2207383baff2 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -46,6 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
 
+  # On Darwin move the libs into the libs output
+  postFixup = lib.optional stdenv.hostPlatform.isDarwin ''
+    mkdir -p $lib
+    mv $out/lib $lib
+  '';
+
   meta = {
     description = "Feature complete cross-platform Wii Remote access library";
     mainProgram = "wiiuseexample";

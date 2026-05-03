From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ophcrack: fix build
Date: Sun, 03 May 2026 17:51:07 +0000
Message-ID: <516172.patch.61feedfa7d3f@nixpkgs.nixlore.dev>
In-Reply-To: <516172@nixpkgs.nixlore.dev>
References: <516172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516172/commits/61feedfa7d3fb10491bbfac0f418eed46465ed31
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index 9ae150020b8c..4a6c6b79ccd6 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -33,9 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ] ++ lib.optional enableGui libsForQt5.wrapQtAppsHook;
   buildInputs = [
     openssl
+    expat
   ]
-  ++ (if enableGui then [ libsForQt5.qtcharts ] else [ expat ])
-  ++ lib.optional stdenv.hostPlatform.isDarwin expat;
+  ++ lib.optional enableGui libsForQt5.qtcharts;
 
   configureFlags = [
     "--with-libssl"
@@ -50,11 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
       [ "--disable-gui" ]
   );
 
-  installPhase = lib.optional stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin
-    cp -R src/ophcrack $out/bin
-  '';
-
   meta = {
     description = "Free Windows password cracker based on rainbow tables";
     homepage = "https://ophcrack.sourceforge.io";

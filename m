From: "warp" <rfilicev6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s-ecosystem: init at 1.0.0
Date: Fri, 21 Aug 2026 11:06:54 +0000
Message-ID: <555022.patch.44c62c19f6d8@nixpkgs.nixlore.dev>
In-Reply-To: <555022@nixpkgs.nixlore.dev>
References: <555022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555022/commits/44c62c19f6d8e027bcc6479b7832fb4a17194cea
X-GitHub-Login: hubbydenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-ecosystem/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/s-/s-ecosystem/package.nix b/pkgs/by-name/s-/s-ecosystem/package.nix
index df78ddb7fcbe..2135c7ae4d91 100644
--- a/pkgs/by-name/s-/s-ecosystem/package.nix
+++ b/pkgs/by-name/s-/s-ecosystem/package.nix
@@ -15,18 +15,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
   };
 
-  postPatch = 
+  postPatch = ''
     substituteInPlace Makefile --replace-fail "g++" "${stdenv.cc}/bin/g++"
-  ;
+  '';
 
-  installPhase = 
+  installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     install -Dm755 sfetch $out/bin/sfetch
     install -Dm755 scat $out/bin/scat
     install -Dm755 sls $out/bin/sls
     runHook postInstall
-  ;
+  '';
 
   meta = {
     description = "Shell utilities: sfetch, scat, sls";
@@ -37,4 +37,3 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
   };
 });
-

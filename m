From: "Alexander Johansen" <alex@alejoh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ntrviewer-hr: remove command in installPhase used for debugging
Date: Sat, 06 Sep 2025 23:57:02 +0000
Message-ID: <440787.patch.b1ba06432d54@nixpkgs.nixlore.dev>
In-Reply-To: <440787@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787/commits/b1ba06432d546a798e6ef4ab4aeebc6bf3f68472
X-GitHub-Login: alejoheu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntrviewer-hr/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
index da9b0378fb43..1b9148aefcaa 100644
--- a/pkgs/by-name/nt/ntrviewer-hr/package.nix
+++ b/pkgs/by-name/nt/ntrviewer-hr/package.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     sdl3
-    libplacebo
-    vulkan-headers
   ];
 
   nativeBuildInputs = [
+    libplacebo
+    vulkan-headers
     librashader
     pkg-config
     lcms
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    ls -la
     mkdir -p $out/bin
     install -m755 ntrviewer $out/bin/ntrviewer
     runHook postInstall

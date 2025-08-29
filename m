From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wayidle: 1.0.0 -> 1.0.1
Date: Fri, 29 Aug 2025 12:07:59 +0000
Message-ID: <438241.patch.b131c65977df@nixpkgs.nixlore.dev>
In-Reply-To: <438241@nixpkgs.nixlore.dev>
References: <438241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438241/commits/b131c65977df334a1eec20e0e4820ba3350ca570
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayidle/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wayidle/package.nix b/pkgs/by-name/wa/wayidle/package.nix
index a72621e91b17..b17ac3daac51 100644
--- a/pkgs/by-name/wa/wayidle/package.nix
+++ b/pkgs/by-name/wa/wayidle/package.nix
@@ -4,15 +4,15 @@
   fetchFromSourcehut,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayidle";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "wayidle";
-    rev = "v${version}";
-    hash = "sha256-DgsktRIGWswSBYeij5OL4nJwWaURv+v+qzOdZnLKG/E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VZfoPD9bpHOQBtDBpG4My7/KJNTKcy5PjFNO2xKmqKg=";
   };
 
   cargoHash = "sha256-rpmMUrVobYa9mGERJnhGsvebzWbuL+51VeuXKUIFdwg=";
@@ -25,4 +25,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "wayidle";
     platforms = platforms.linux;
   };
-}
+})

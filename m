From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wasynth: remove with lib
Date: Fri, 29 Aug 2025 13:22:30 +0000
Message-ID: <438259.patch.d71f80404d4a@nixpkgs.nixlore.dev>
In-Reply-To: <438259@nixpkgs.nixlore.dev>
References: <438259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438259/commits/d71f80404d4ae3df3b4035a8a6452330c30e3ada
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasynth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasynth/package.nix b/pkgs/by-name/wa/wasynth/package.nix
index fad7daa3a029..402784849f38 100644
--- a/pkgs/by-name/wa/wasynth/package.nix
+++ b/pkgs/by-name/wa/wasynth/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--generate-lockfile" ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "WebAssembly translation tools for various languages";
     longDescription = ''
       Wasynth provides the following WebAssembly translation tools:
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
        * wasm2luau: translate WebAssembly Luau source code
     '';
     homepage = "https://github.com/Rerumu/Wasynth";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ wackbyte ];
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ wackbyte ];
   };
 })

From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: add `withImageSupport` guard to allow closure size reduction
Date: Sun, 05 Jul 2026 13:09:55 +0000
Message-ID: <538666.patch.33aea887d585@nixpkgs.nixlore.dev>
In-Reply-To: <538666@nixpkgs.nixlore.dev>
References: <538666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538666/commits/33aea887d585f7cdc22ddd7dc9c2b7df5b8596eb
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index a5a867984735..b590b73de755 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -11,8 +11,13 @@
   libgbm,
   makeWrapper,
   playwright-driver,
+  withImageSupport ? lib.meta.availableOn stdenv.hostPlatform libdrm,
 }:
 
+assert lib.assertMsg (
+  withImageSupport -> lib.meta.availableOn stdenv.hostPlatform libdrm
+) "d2: withImageSupport is not supported on ${stdenv.hostPlatform.system} (requires libdrm)";
+
 buildGoModule (finalAttrs: {
   pname = "d2";
   version = "0.7.1";
@@ -39,7 +44,8 @@ buildGoModule (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform libdrm) [
+  # playwright-drivers.browsers pulls down ~2GB+ for Webkit, Chrome, Firefox etc
+  buildInputs = lib.optionals withImageSupport [
     libgbm
     playwright-driver.browsers
   ];
@@ -50,7 +56,7 @@ buildGoModule (finalAttrs: {
     installManPage ci/release/template/man/d2.1
   ''
   # Wrap the d2 executable to set LD_LIBRARY_PATH for Playwright
-  + lib.optionalString (finalAttrs.buildInputs != [ ]) ''
+  + lib.optionalString withImageSupport ''
     wrapProgram $out/bin/d2 \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
   '';

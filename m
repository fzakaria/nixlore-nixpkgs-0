From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] d2: add support for tala
Date: Wed, 17 Jun 2026 13:12:10 +0000
Message-ID: <532664.patch.f079a84c687e@nixpkgs.nixlore.dev>
In-Reply-To: <532664@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664/commits/f079a84c687e44da29fa7ccc1cc13049772b6ff4
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 4be41b866941..3039311e4996 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -11,7 +11,9 @@
   libgbm,
   makeWrapper,
   playwright-driver,
+  tala,
   withImageSupport ? lib.meta.availableOn stdenv.hostPlatform libdrm,
+  withTala ? false,
 }:
 
 assert lib.assertMsg (
@@ -55,10 +57,13 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     installManPage ci/release/template/man/d2.1
   ''
-  # Wrap the d2 executable to set LD_LIBRARY_PATH for Playwright
-  + lib.optionalString withImageSupport ''
-    wrapProgram $out/bin/d2 \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+  # Wrap the d2 executable to set LD_LIBRARY_PATH for Playwright and add tala to PATH
+  + lib.optionalString (withImageSupport || withTala) ''
+    makeWrapperArgs=(
+      ${lib.optionalString withImageSupport "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}"}
+      ${lib.optionalString withTala "--prefix PATH : ${lib.makeBinPath [ tala ]}"}
+    )
+    wrapProgram $out/bin/d2 "''${makeWrapperArgs[@]}"
   '';
 
   preCheck = ''

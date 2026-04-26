From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] graphite: 0-unstable-2026-03-29 -> 0-unstable-2026-05-02
Date: Sun, 26 Apr 2026 18:04:17 +0000
Message-ID: <513755.patch.ebe40cd20222@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755/commits/ebe40cd20222009b0301bb1d5d6cae0d057a071b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index df9c0ef9d7a4..b57a4e36a153 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -31,16 +31,16 @@
 }:
 
 let
-  version = "0-unstable-2026-03-29";
-  rev = "203910a92f20b9bc4127eac4c5bb4a5492c8c293";
+  version = "0-unstable-2026-05-02";
+  rev = "ab7f59ca61004a1b11f9ae4b1c511cefc7a0f404";
 
-  srcHash = "sha256-WBPRI5FQ17ZioSHzOZf0ChuxVtyniuez1OaSo66KqGg=";
-  shaderHash = "sha256-uc6FU0df5Xqp6YXEwODULhgUjSQvjRFGvdk+uFB7II0=";
-  cargoHash = "sha256-h6FtvgzAPCtdRaFoGZBVcXGDLOt12IFk1CSW8nwZB94=";
-  npmHash = "sha256-WF6MuiCIW/vWpTN9Jj5srClUNJTVIgxfqna6/y1N9kE=";
+  srcHash = "sha256-DV3/1dgtUiTmGkOm4z3GVJcWzvCjO/crzc/l8ovW0XA=";
+  shaderHash = "sha256-76hOCx1fpFBI5nVmIAIGd2StCRzhbCgs+GHMvxbflLc=";
+  cargoHash = "sha256-ZesLyXKjz2CSrAWUT5Hq6w97pR55I+C79qPwF0dqXXI=";
+  npmHash = "sha256-AX5Jqk2E+WyQJyHbgvvq74MRsYmWUju4bOkabhYoeig=";
 
-  brandingRev = "8ae15dc9c51a3855475d8cab1d0f29d9d9bc622c";
-  brandingHash = "sha256-mHdwHK2lEeFQWNrjbusvRULEmm03dP+0JM5bnUgHcF8=";
+  brandingRev = "1939ca82f3341427059e15bfa205f7c22aaf867a";
+  brandingHash = "sha256-SDnCpLuppHVE7cUVidevH2O/2ma0S2tuQDhFkS/JLvA=";
 
   src = fetchFromGitHub {
     owner = "GraphiteEditor";
@@ -166,6 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf \
       --set-rpath "${lib.makeLibraryPath libraries}:${cefPath}" \
       --add-needed libGL.so \
+      --add-needed libEGL.so \
       $out/bin/graphite
 
     remove-references-to -t ${rustc} $out/bin/graphite

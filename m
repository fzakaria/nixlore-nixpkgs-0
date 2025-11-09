From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] budgie-user-indicator-redux: 1.0.2 -> 1.1.0
Date: Sun, 09 Nov 2025 15:33:10 +0000
Message-ID: <460083.patch.dcfc769265dd@nixpkgs.nixlore.dev>
In-Reply-To: <460083@nixpkgs.nixlore.dev>
References: <460083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460083/commits/dcfc769265dd4d744dae8ab88162293c6c824d6c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/EbonJaeger/budgie-user-indicator-redux/compare/v1.0.2...v1.1.0

Switch to budgie-2.0.
---
 .../bu/budgie-user-indicator-redux/package.nix       | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
index 4c398702469d..1da60058ec24 100644
--- a/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
+++ b/pkgs/by-name/bu/budgie-user-indicator-redux/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-user-indicator-redux";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "EbonJaeger";
     repo = "budgie-user-indicator-redux";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-X9b4H4PnrYGb/T7Sg9iXQeNDLoO1l0VCdbOCGUAgwC4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZvT114F0g+3zpskyb4Bn6grAXHWtMqRqb9MzfF0WLQ8=";
   };
 
   nativeBuildInputs = [
@@ -44,12 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     sassc
   ];
 
-  postPatch = ''
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
-    substituteInPlace meson.build \
-      --replace-fail "dependency('libpeas-1.0', version: '>= 1.26.0')" "dependency('libpeas-2')"
-  '';
-
   passthru = {
     updateScript = nix-update-script { };
   };

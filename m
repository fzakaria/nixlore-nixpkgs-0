From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waf: enable structuredAttrs, use tag, --replace-fail
Date: Thu, 26 Nov 2026 10:42:40 +0000
Message-ID: <593549.patch.57452ef7fddc@nixpkgs.nixlore.dev>
In-Reply-To: <593549@nixpkgs.nixlore.dev>
References: <593549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593549/commits/57452ef7fddc8c53e7ebed0ebf3ca7944fdd036a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waf/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waf/package.nix b/pkgs/by-name/wa/waf/package.nix
index 5d8f113d041f..e61654fc403e 100644
--- a/pkgs/by-name/wa/waf/package.nix
+++ b/pkgs/by-name/wa/waf/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitLab {
     owner = "ita1024";
     repo = "waf";
-    rev = "waf-${finalAttrs.version}";
+    tag = "waf-${finalAttrs.version}";
     hash = "sha256-myPGbJW/RkOtEas+qZ/vTL66bekwDBPhC6AmfXECkcw=";
   };
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       python waf-light build ${extraToolsList}
 
       substituteInPlace waf \
-        --replace "w = test(i + '/lib/' + dirname)" \
+        --replace-fail "w = test(i + '/lib/' + dirname)" \
                   "w = test('$out/${python3.sitePackages}')"
 
       runHook postBuild
@@ -77,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://waf.io";
     description = "Meta build system";

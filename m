From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] json-c: enable structuredAttrs, use tag
Date: Tue, 11 Aug 2026 11:47:07 +0000
Message-ID: <551457.patch.62d666d341ad@nixpkgs.nixlore.dev>
In-Reply-To: <551457@nixpkgs.nixlore.dev>
References: <551457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551457/commits/62d666d341ad9fcbb4cc0efcccc63a8da804982d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json_c/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/json_c/package.nix b/pkgs/by-name/js/json_c/package.nix
index 1cebf1e83bd9..b84b4e89f7d3 100644
--- a/pkgs/by-name/js/json_c/package.nix
+++ b/pkgs/by-name/js/json_c/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "json-c";
     repo = "json-c";
-    rev = "json-c-0.18-20240915";
+    tag = "json-c-0.18-20240915";
     hash = "sha256-UyMXr8Vc6kDOx1/lD2YKPiHdaTotXAF9ak0yQuwrSUA=";
   };
 
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_APPS" false)
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "JSON implementation in C";
     longDescription = ''

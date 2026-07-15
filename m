From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wordpress_*: modernize
Date: Wed, 15 Jul 2026 20:53:56 +0000
Message-ID: <542360.patch.fa88ad0f4d13@nixpkgs.nixlore.dev>
In-Reply-To: <542360@nixpkgs.nixlore.dev>
References: <542360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542360/commits/fa88ad0f4d13ad8538bdad17f52aa1b6cf177b29
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b20888d2b5717e62c2f4590d92ce4ede1373752)
---
 pkgs/servers/web-apps/wordpress/generic.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
index 6489843a8a22..1bb1076e760b 100644
--- a/pkgs/servers/web-apps/wordpress/generic.nix
+++ b/pkgs/servers/web-apps/wordpress/generic.nix
@@ -8,12 +8,15 @@
   writeScript,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wordpress";
   inherit version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
-    url = "https://wordpress.org/${pname}-${version}.tar.gz";
+    url = "https://wordpress.org/wordpress-${finalAttrs.version}.tar.gz";
     inherit hash;
   };
 
@@ -50,8 +53,8 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://wordpress.org";
     description = "Open source software you can use to create a beautiful website, blog, or app";
-    license = [ lib.licenses.gpl2Plus ];
-    maintainers = [ lib.maintainers.basvandijk ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ basvandijk ];
     platforms = lib.platforms.all;
   };
-}
+})

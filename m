From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimpPlugins.exposureBlend: drop
Date: Mon, 13 Oct 2025 00:47:32 +0000
Message-ID: <451517.patch.d971b714f397@nixpkgs.nixlore.dev>
In-Reply-To: <451517@nixpkgs.nixlore.dev>
References: <451517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451517/commits/d971b714f3979281198438002b7bfff224b39883
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was marked broken in 2019.

Dropping per RFC 180, and not leaving an alias because it's been "throwing" for 6 years.
---
 pkgs/applications/graphics/gimp/plugins/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 80944bfe21f8..1c5a76ef23d9 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -362,16 +362,6 @@ lib.makeScope pkgs.newScope (
 
     # =============== simple script files ====================
 
-    # also have a look at enblend-enfuse in all-packages.nix
-    exposureBlend = scriptDerivation {
-      name = "exposure-blend";
-      src = fetchurl {
-        url = "http://tir.astro.utoledo.edu/jdsmith/code/eb/exposure-blend.scm";
-        sha256 = "1b6c9wzpklqras4wwsyw3y3jp6fjmhnnskqiwm5sabs8djknfxla";
-      };
-      meta.broken = true;
-    };
-
     lightning = scriptDerivation {
       name = "Lightning";
       src = fetchurl {

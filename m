From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trackballs: 1.3.4 -> 1.3.5 (including cmake-4 fixes)
Date: Tue, 14 Oct 2025 20:15:25 +0000
Message-ID: <452051.patch.8636dbdf6516@nixpkgs.nixlore.dev>
In-Reply-To: <452051@nixpkgs.nixlore.dev>
References: <452051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452051/commits/8636dbdf65163aeceba296e131c84e1fa1c0ecd6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/trackballs/trackballs/releases/tag/v1.3.5
---
 pkgs/by-name/tr/trackballs/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/trackballs/package.nix b/pkgs/by-name/tr/trackballs/package.nix
index fa1f14d7d06c..a4735dbcff34 100644
--- a/pkgs/by-name/tr/trackballs/package.nix
+++ b/pkgs/by-name/tr/trackballs/package.nix
@@ -16,19 +16,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trackballs";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromGitHub {
     owner = "trackballs";
     repo = "trackballs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JKSiNe5mu8rRztUhduGFY6IsSMx6VyBqKcGO5EssI+8=";
+    hash = "sha256-Zy4o/khWAdy27P6WIU7gouNTYXLgN5ursSoSDDboXAk=";
   };
 
-  postPatch = ''
-    substituteInPlace src/glHelp.h --replace-fail _TTF_Font TTF_Font
-  '';
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     zlib

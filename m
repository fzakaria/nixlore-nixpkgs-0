From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odyssey: 1.3 -> 1.5.0
Date: Tue, 24 Mar 2026 00:17:28 +0000
Message-ID: <502873.patch.27b187f55395@nixpkgs.nixlore.dev>
In-Reply-To: <502873@nixpkgs.nixlore.dev>
References: <502873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502873/commits/27b187f55395b8a188191a1956ad87905f2ec435
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odyssey/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/od/odyssey/package.nix b/pkgs/by-name/od/odyssey/package.nix
index 6f03d92a6af4..f776d973e23f 100644
--- a/pkgs/by-name/od/odyssey/package.nix
+++ b/pkgs/by-name/od/odyssey/package.nix
@@ -11,23 +11,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odyssey";
-  version = "1.3";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "yandex";
     repo = "odyssey";
-    rev = finalAttrs.version;
-    sha256 = "sha256-1ALTKRjpKmmFcAuhmgpcbJBkNuUlTyau8xWDRHh7gf0=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-70h8JJH9+2xmgrADz106DNBLGUH0gnvatoeAbD03eKY=";
   };
 
   patches = [
-    # Fix compression build. Remove with the next release. https://github.com/yandex/odyssey/pull/441
     (fetchpatch {
-      url = "https://github.com/yandex/odyssey/commit/01ca5b345c4483add7425785c9c33dfa2c135d63.patch";
-      sha256 = "sha256-8UPkZkiI08ZZL6GShhug/5/kOVrmdqYlsD1bcqfxg/w=";
+      url = "https://github.com/yandex/odyssey/commit/51c0e777aa45157f4f03fbd036113ce6d11ca41f.patch?full_index=1";
+      hash = "sha256-yytyA2K62v7XwJQ+WJnBGh87AVyeOv0cuzlQ7oYnhFg=";
     })
-    # Fixes kiwi build.
-    ./fix-missing-c-header.patch
   ];
 
   nativeBuildInputs = [ cmake ];

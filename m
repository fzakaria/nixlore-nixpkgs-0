From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/customisation/makeOverridable: inline mirrorFunctionArgs
Date: Thu, 15 Oct 2026 04:38:13 +0000
Message-ID: <574245.patch.e16cf3013bcb@nixpkgs.nixlore.dev>
In-Reply-To: <574245@nixpkgs.nixlore.dev>
References: <574245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574245/commits/e16cf3013bcb699cf360b2f46875326ebfdd9fe8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index fb4d4da7623f..3b7f68580053 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -151,8 +151,12 @@ rec {
   makeOverridable =
     f:
     let
+      fArgs = functionArgs f;
       # Creates a functor with the same arguments as f
-      mirrorArgs = mirrorFunctionArgs f;
+      mirrorArgs = g: {
+        __functor = self: g;
+        __functionArgs = fArgs;
+      };
 
       f' =
         origArgs:

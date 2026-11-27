From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] magic-wormhole: fix unstable hash caused by export-subst
Date: Fri, 27 Nov 2026 09:30:04 +0000
Message-ID: <594039.patch.49d5e2c9f05c@nixpkgs.nixlore.dev>
In-Reply-To: <594039@nixpkgs.nixlore.dev>
References: <594039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594039/commits/49d5e2c9f05c9078ce69412d40aab2d28385cf86
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97935efd0423878b79cb9ef6eefbd4d909b95a97)
---
 pkgs/development/python-modules/magic-wormhole/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index e0201109c2af..934bb2c845ce 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -49,7 +49,12 @@ buildPythonPackage (finalAttrs: {
     owner = "magic-wormhole";
     repo = "magic-wormhole";
     tag = finalAttrs.version;
-    hash = "sha256-/0zszNZpWBcpjO/8Fi+vvTLAKf9+c0jAsIuhQFRJ4Mw=";
+    # Work around irreproducible usage of export-subst by manually fixing $Format:%d$.
+    postFetch = ''
+      sed -Ei 's/^(\s+git_refnames = ").*"$/\1 (tag: ${finalAttrs.src.tag})"/' $out/src/wormhole/_version.py
+      grep -Exq '\s+git_refnames = " \(tag: ${finalAttrs.src.tag}\)"' $out/src/wormhole/_version.py
+    '';
+    hash = "sha256-KOKxgruxHqIyyvfO3lkVrkBt7wVCTnxO4L/hSYCMuGY=";
   };
 
   postPatch =

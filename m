From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.showWarnings: inherit lib functions, beta reduce for free
Date: Thu, 21 May 2026 19:07:44 +0000
Message-ID: <522759.patch.f23b117e50f3@nixpkgs.nixlore.dev>
In-Reply-To: <522759@nixpkgs.nixlore.dev>
References: <522759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522759/commits/f23b117e50f3742b1b29d46d27898d4c2d8e0d31
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 846d6cc5a1f5..1fa1974910c8 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -13,6 +13,7 @@ let
     warn
     ;
   inherit (lib)
+    foldr
     fromJSON
     isString
     readFile
@@ -1047,7 +1048,7 @@ in
 
   info = msg: builtins.trace "INFO: ${msg}";
 
-  showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
+  showWarnings = warnings: res: foldr warn res warnings;
 
   ## Function annotations
 

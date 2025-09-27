From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.customisation: inherit unsafeGetAttrsPos in let-in
Date: Sat, 27 Sep 2025 20:27:58 +0000
Message-ID: <446760.patch.4fa63ffccacf@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760/commits/4fa63ffccacf5226242d52e3b8c2fd5204951f3e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 16f248cd1b20..19c77633e6e3 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -3,6 +3,7 @@
 let
   inherit (builtins)
     intersectAttrs
+    unsafeGetAttrPos
     ;
   inherit (lib)
     functionArgs
@@ -303,7 +304,7 @@ rec {
       errorForArg =
         arg:
         let
-          loc = builtins.unsafeGetAttrPos arg fargs;
+          loc = unsafeGetAttrPos arg fargs;
         in
         "Function called without required argument \"${arg}\" at "
         + "${loc.file}:${toString loc.line}${prettySuggestions (getSuggestions arg)}";

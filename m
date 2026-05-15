From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.isFunction: save an attribute lookup
Date: Fri, 15 May 2026 01:58:52 +0000
Message-ID: <520296.patch.77334757d7e3@nixpkgs.nixlore.dev>
In-Reply-To: <520296@nixpkgs.nixlore.dev>
References: <520296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520296/commits/77334757d7e3908b247bd3072d38d5d025f20e3a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index fcd9a8791dcf..9a7305d500e1 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1123,7 +1123,11 @@ in
     isFunction : Any -> Bool
     ```
   */
-  isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
+  isFunction =
+    let
+      isFunction = builtins.isFunction;
+    in
+    f: isFunction f || (f ? __functor && isFunction (f.__functor f));
 
   /**
     `mirrorFunctionArgs f g` creates a new function `g'` with the same behavior as `g` (`g' x == g x`)

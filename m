From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.isFunction: no error on non-function __functor
Date: Fri, 14 Aug 2026 17:01:28 +0000
Message-ID: <552711.patch.707263e1ba56@nixpkgs.nixlore.dev>
In-Reply-To: <552711@nixpkgs.nixlore.dev>
References: <552711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552711/commits/707263e1ba56a9ff03c7cfedf59bf41f3baf8f16
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9288a9e1b1db..f333440ee384 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1128,7 +1128,7 @@ in
     let
       isFunction = builtins.isFunction;
     in
-    f: isFunction f || (f ? __functor && isFunction (f.__functor f));
+    f: isFunction f || (f ? __functor && isFunction f.__functor && isFunction (f.__functor f));
 
   /**
     `mirrorFunctionArgs f g` creates a new function `g'` with the same behavior as `g` (`g' x == g x`)

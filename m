From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: make `warnOnInstantiate` recurse into `overrideAttrs` result
Date: Mon, 09 Feb 2026 17:13:32 +0000
Message-ID: <488797.patch.d6b70122453e@nixpkgs.nixlore.dev>
In-Reply-To: <488797@nixpkgs.nixlore.dev>
References: <488797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488797/commits/d6b70122453e9e77815d53a1dcb574f89686a2cd
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This silences many `vimPlugins` warnings that are printed too eagerly
when using `nix search`.
---
 lib/derivations.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/derivations.nix b/lib/derivations.nix
index b092bd3b6f98..8f56f4946117 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -255,5 +255,12 @@ in
         "outputName"
       ];
     in
-    drv // mapAttrs (_: lib.warn msg) drvToWrap;
+    drv
+    // mapAttrs (_: lib.warn msg) drvToWrap
+    // (
+      if drv ? overrideAttrs && builtins.isFunction drv.overrideAttrs then
+        { overrideAttrs = x: lib.derivations.warnOnInstantiate msg (drv.overrideAttrs x); }
+      else
+        { }
+    );
 }

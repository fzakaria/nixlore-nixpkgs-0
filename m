From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Mon, 11 Aug 2025 22:47:28 +0000
Message-ID: <432411.c3177112891@nixpkgs.nixlore.dev>
In-Reply-To: <432411@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#issuecomment-3177112891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**nitpick**: Un-refactor by removing `with` usage.

``` diff
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index d3b563f89ded..0fc032d220fb 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -68,13 +68,10 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     xxHash
     fmt
   ]
-  ++ lib.optionals withQt (
-    with qt6;
-    [
-      qtbase
-      qtdeclarative
-    ]
-  );
+  ++ lib.optionals withQt [
+    qt6.qtbase
+    qt6.qtdeclarative
+  ];

   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")

```

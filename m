From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell-modules/generic-builder: avoid genericClosure on empty list
Date: Tue, 28 Jul 2026 14:06:06 +0000
Message-ID: <546701.patch.4d207448ccf8@nixpkgs.nixlore.dev>
In-Reply-To: <546701@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701/commits/4d207448ccf894abc374fa0616b3fd2d2452c2f6
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4800d8e2089a..27cd87fa075c 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -520,7 +520,7 @@ let
   # derivation as if they were propagated from their dependencies which allows
   # pkg-config --static to work in most cases.
   allPkgconfigDepends =
-    if __propagatePkgConfigDepends then
+    if __propagatePkgConfigDepends && allPkgconfigDepends' != [ ] then
       let
         # If __onlyPropagateKnownPkgConfigModules is set, packages without
         # meta.pkgConfigModules will be filtered out, otherwise all packages in

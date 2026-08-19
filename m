From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] lsr: use fetchFromTangled
Date: Wed, 19 Aug 2026 10:13:43 +0000
Message-ID: <554240.patch.ee95c664a72e@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/ee95c664a72ecb14bb4b00a78876e2f3c1e09b9d
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsr/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
index 1ac21a8e9c31..0923f72d8d18 100644
--- a/pkgs/by-name/ls/lsr/package.nix
+++ b/pkgs/by-name/ls/lsr/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   installShellFiles,
-  fetchgit,
+  fetchFromTangled,
   zig_0_14,
   versionCheckHook,
 }:
@@ -16,14 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchgit {
-    url = "https://tangled.sh/@rockorager.dev/lsr";
-    rev = "v${finalAttrs.version}";
-    sparseCheckout = [
-      "src"
-      "docs"
-    ];
-    hash = "sha256-VeB0R/6h9FXSzBfx0IgpGlBz16zQScDSiU7ZvTD/Cds=";
+  src = fetchFromTangled {
+    did = "did:plc:7sufqp5jkgsrtsit7gd5wpo2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Te6GKPnW0XFliSjTI9UhkmT72AEmuUXfO7xNrV01mJk=";
   };
 
   zigDeps = zig.fetchDeps {

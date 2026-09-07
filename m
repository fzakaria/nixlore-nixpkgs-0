From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typesetter: 0.13.5 -> 0.15.2
Date: Mon, 07 Sep 2026 13:31:58 +0000
Message-ID: <560888.patch.f14d1e3e3efe@nixpkgs.nixlore.dev>
In-Reply-To: <560888@nixpkgs.nixlore.dev>
References: <560888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560888/commits/f14d1e3e3efe1abbe3bcb7a5032d50ffca7fd444
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://codeberg.org/haydn/typesetter/compare/v0.13.5...v0.15.2
---
 pkgs/by-name/ty/typesetter/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index 08749a07a0bb..721cf04e4cd9 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -13,6 +13,7 @@
   pkg-config,
   python3,
   rustc,
+  shared-mime-info,
   wrapGAppsHook4,
 
   # buildInputs
@@ -30,19 +31,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typesetter";
-  version = "0.13.5";
+  version = "0.15.2";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "haydn";
     repo = "typesetter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sJUuc7Ado0NFbLrnO3WVxgMA2l5Uh7X0uLvJVhgwwPA=";
+    hash = "sha256-ck7kW2dVBvl0zbXurTXaxQetWZ57mVSmVl1mE3zg2YE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-E2ADu5jo8ulXGIw+vd9m4oFcxMMvo85oIetsIJy9ql4=";
+    hash = "sha256-n50EBOcwrbFPQAxfxK3fQWPSp/g6DRIbETOlS+ooWgo=";
   };
 
   strictDeps = true;
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     rustPlatform.cargoSetupHook
     rustc
+    shared-mime-info # update-mime-database
     wrapGAppsHook4
   ];
 

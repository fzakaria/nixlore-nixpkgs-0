From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] aba: use finalAttrs
Date: Mon, 23 Nov 2026 21:25:19 +0000
Message-ID: <592270.patch.6c7af180ccd8@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/6c7af180ccd8244ae793a1ddd389dc854869651b
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/aba/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
index 4d398ecd7d07..b1205495d3ff 100644
--- a/pkgs/by-name/ab/aba/package.nix
+++ b/pkgs/by-name/ab/aba/package.nix
@@ -6,17 +6,14 @@
   rustPlatform,
   scdoc,
 }:
-let
-  version = "0.8.0";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aba";
-  inherit version;
+  version = "0.8.0";
 
   src = fetchFromSourcehut {
     owner = "~onemoresuza";
     repo = "aba";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-2zVQNchL4DFh2v2/kwupJTBSmXiKqlxzUMrP9TbfCMs=";
   };
 
@@ -51,9 +48,9 @@ rustPlatform.buildRustPackage {
     description = "Address book for aerc";
     homepage = "https://sr.ht/~onemoresuza/aba/";
     changelog = "https://git.sr.ht/~onemoresuza/aba/tree/main/item/CHANGELOG.md";
-    downloadPage = "https://git.sr.ht/~onemoresuza/aba/refs/${version}";
+    downloadPage = "https://git.sr.ht/~onemoresuza/aba/refs/${finalAttrs.version}";
     maintainers = with lib.maintainers; [ onemoresuza ];
     license = lib.licenses.isc;
     mainProgram = "aba";
   };
-}
+})

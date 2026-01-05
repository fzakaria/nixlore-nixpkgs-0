From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-converter: 0-unstable-2025-12-29 -> 1.0.0
Date: Mon, 05 Jan 2026 12:18:03 +0000
Message-ID: <477129.patch.d2e93ab59baa@nixpkgs.nixlore.dev>
In-Reply-To: <477129@nixpkgs.nixlore.dev>
References: <477129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477129/commits/d2e93ab59baa6b80cd319735272fe71ea8a06e1e
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-converter/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nix-converter/package.nix b/pkgs/by-name/ni/nix-converter/package.nix
index 318e181fcac2..1e7ed5b459ca 100644
--- a/pkgs/by-name/ni/nix-converter/package.nix
+++ b/pkgs/by-name/ni/nix-converter/package.nix
@@ -4,16 +4,15 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "nix-converter";
-  version = "0-unstable-2025-12-29";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "theobori";
     repo = "nix-converter";
-    rev = "6e5c00e94f078a1eea610e736e7e1fb8349b1ab5";
-    hash = "sha256-Pdw/vUgfEws+EOyFT9WK8SjZP6DCVJkWWJgI01+5+KI=";
+    tag = finalAttrs.version;
+    hash = "sha256-RfZcQsDPZJZXggvjF0JQqUXg5p2WnMjYANkDXkQZIhU=";
   };
 
   vendorHash = "sha256-Ay1f9sk8RuJyOS7hl/lrscpxdlIgm9dMow/xTFoR+H4=";
@@ -35,4 +34,4 @@ buildGoModule {
     ];
     mainProgram = "nix-converter";
   };
-}
+})

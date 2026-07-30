From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oq: fix jq error on spec
Date: Thu, 30 Jul 2026 23:27:19 +0000
Message-ID: <547584.patch.4d31973921a9@nixpkgs.nixlore.dev>
In-Reply-To: <547584@nixpkgs.nixlore.dev>
References: <547584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547584/commits/4d31973921a9568e97ac38ad64987bcb8708841c
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applies patch https://github.com/Blacksmoke16/oq/pull/142 to make it
build again.

Recommended to merge before #512881 gets merged to prevent oq build fail when the crystal version bumps to 1.20.3
---
 pkgs/by-name/oq/oq/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/oq/oq/package.nix b/pkgs/by-name/oq/oq/package.nix
index 966db6613904..ba93ac3dfeed 100644
--- a/pkgs/by-name/oq/oq/package.nix
+++ b/pkgs/by-name/oq/oq/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   crystal,
   jq,
   libxml2,
@@ -18,6 +19,13 @@ crystal.buildCrystalPackage rec {
     sha256 = "sha256-AgUVHlk39J1V1Vv91FjglT4mSbP4IHiRlTrlfmrJxfY=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Blacksmoke16/oq/commit/151b5b1d60ed1cafa9fc2a1ec175dcd1732a3961.diff";
+      hash = "sha256-xWZ1U2A1ClwviSdGMvBeBgA16qKLuUzdBRmJblM7DAc=";
+    })
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ libxml2 ];
   nativeCheckInputs = [ jq ];

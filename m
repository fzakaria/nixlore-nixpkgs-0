From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neothesia: 0.3.1 -> 0.4.0, fix edge case test
Date: Thu, 05 Mar 2026 15:43:50 +0000
Message-ID: <496921.patch.58aaf4cf07b2@nixpkgs.nixlore.dev>
In-Reply-To: <496921@nixpkgs.nixlore.dev>
References: <496921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496921/commits/58aaf4cf07b288b8fb64bdb8e41e04a4d600bb50
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neothesia/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 3d4656723b89..9aa6d9eb1dde 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -13,18 +13,26 @@
   libxi,
   libxcursor,
   libx11,
+  fetchpatch,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neothesia";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "PolyMeilex";
     repo = "Neothesia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qYwBSye6RYClSlWmHwuy/rxq9w5932tR33Z+o2S1l8k=";
+    hash = "sha256-5DuyWuDJ08S12C3OWhC9mLhQvPCfWMdJCRUOWtKq/+k=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/PolyMeilex/Neothesia/commit/c450689134e5e767293ae9a4878a0396e585259b.patch";
+      hash = "sha256-A7GuaEHIfSFrvS1SCBWGCuh3rvb2gaaw8dQ970f6u2Y=";
+    })
+  ];
+
   buildInputs = [
     ffmpeg_7
     alsa-lib
@@ -36,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-mXeNAVYqPsBWiUZFV/atx/xjLgFNarm2HwI7k/NaAbc=";
+  cargoHash = "sha256-gX9DlgPgrM8KukX3auxbBKpJq7QG4+kRhHSUk3eQjAQ=";
 
   cargoBuildFlags = [
     "-p neothesia -p neothesia-cli"

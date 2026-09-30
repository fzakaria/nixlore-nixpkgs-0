From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.fixed-points.composeExtensions: inline let variable
Date: Wed, 30 Sep 2026 02:33:36 +0000
Message-ID: <568472.patch.e64ec748f1f1@nixpkgs.nixlore.dev>
In-Reply-To: <568472@nixpkgs.nixlore.dev>
References: <568472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568472/commits/e64ec748f1f1ebd8e9005649cb4a3b25ab4a0d4f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only used once.
---
 lib/fixed-points.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 8fd3acb59813..699b2bc39513 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -341,9 +341,8 @@ rec {
     f: g: final: prev:
     let
       fApplied = f final prev;
-      prev' = prev // fApplied;
     in
-    fApplied // g final prev';
+    fApplied // g final (prev // fApplied);
 
   /**
     Composes a list of [`overlays`](#chap-overlays) and returns a single overlay function that combines them.

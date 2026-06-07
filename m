From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] pkgs.formats.cdn: remove no-op merge
Date: Sun, 07 Jun 2026 12:52:15 +0000
Message-ID: <529122.patch.bffa9f19fbb5@nixpkgs.nixlore.dev>
In-Reply-To: <529122@nixpkgs.nixlore.dev>
References: <529122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529122/commits/bffa9f19fbb5f04b807049b266e66ed28a716bcc
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The json format only contains `type` and `generate` attributes, so
merging replaces both of them.
---
 pkgs/pkgs-lib/formats.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 1f63c44232f0..3576a00e9943 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -495,8 +495,7 @@ optionalAttrs allowAliases aliases
   */
   cdn =
     { }:
-    json { }
-    // {
+    {
       type = serializableValueWith { typeName = "CDN"; };
 
       generate =

From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/impure-overlays.nix: must be functions
Date: Wed, 03 Dec 2025 14:23:33 +0000
Message-ID: <467498.patch.6264db5dddf3@nixpkgs.nixlore.dev>
In-Reply-To: <467498@nixpkgs.nixlore.dev>
References: <467498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467498/commits/6264db5dddf34306f84ad066f94a191a32112746
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

followup to #466860
---
 pkgs/top-level/impure-overlays.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/impure-overlays.nix b/pkgs/top-level/impure-overlays.nix
index a46571d08840..3d0c6831b919 100644
--- a/pkgs/top-level/impure-overlays.nix
+++ b/pkgs/top-level/impure-overlays.nix
@@ -38,7 +38,10 @@ let
       )
     else
       # it's a file, so the result is the contents of the file itself
-      [ (import path) ];
+      let
+        overlay = import path;
+      in
+      if builtins.isFunction overlay then [ overlay ] else overlay;
 in
 if pathOverlays != "" && builtins.pathExists pathOverlays then
   overlays pathOverlays

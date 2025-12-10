From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] pkgs/impure-overlays.nix: must always yield a list
Date: Wed, 10 Dec 2025 00:54:05 +0000
Message-ID: <469452.patch.e2139c2c73d6@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/e2139c2c73d6427ff0d2f354c4167de88b7f8961
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 7c96bdd2e2802fc40225638f3177f07ca50f886f)
---
 pkgs/top-level/impure-overlays.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/impure-overlays.nix b/pkgs/top-level/impure-overlays.nix
index 522bb3267429..a46571d08840 100644
--- a/pkgs/top-level/impure-overlays.nix
+++ b/pkgs/top-level/impure-overlays.nix
@@ -38,7 +38,7 @@ let
       )
     else
       # it's a file, so the result is the contents of the file itself
-      import path;
+      [ (import path) ];
 in
 if pathOverlays != "" && builtins.pathExists pathOverlays then
   overlays pathOverlays

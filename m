From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/impure-overlays.nix: must always yield a list
Date: Mon, 01 Dec 2025 15:40:58 +0000
Message-ID: <466860.patch.7c96bdd2e280@nixpkgs.nixlore.dev>
In-Reply-To: <466860@nixpkgs.nixlore.dev>
References: <466860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466860/commits/7c96bdd2e2802fc40225638f3177f07ca50f886f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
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

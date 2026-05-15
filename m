From: "nothingneko" <me@jaiden.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/by-name/fl/flatbuddy/package.nix
Date: Fri, 15 May 2026 19:28:03 +0000
Message-ID: <520605.patch.c60d3279181b@nixpkgs.nixlore.dev>
In-Reply-To: <520605@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605/commits/c60d3279181b25bb6343cb6e154c55c19f56fa1c
X-GitHub-Login: nothingneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/fl/flatbuddy/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
index c5c03225aa3b..a9d0fda1bf27 100644
--- a/pkgs/by-name/fl/flatbuddy/package.nix
+++ b/pkgs/by-name/fl/flatbuddy/package.nix
@@ -28,12 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 flatbuddy        $out/bin/flatbuddy
-    install -Dm755 flatbuddy-build   $out/bin/flatbuddy-build
-    install -Dm755 flatbuddy-exec    $out/bin/flatbuddy-exec
-    install -Dm755 flatbuddy-inspect $out/bin/flatbuddy-inspect
-    install -Dm755 flatbuddy-lint    $out/bin/flatbuddy-lint
-    install -Dm755 flatbuddy-track   $out/bin/flatbuddy-track
+    for bin in flatbuddy flatbuddy-build flatbuddy-exec flatbuddy-inspect flatbuddy-lint flatbuddy-track; do
+      install -Dm755 $bin $out/bin/$bin
+    done
     ln -s flatbuddy $out/bin/fb
 
     runHook postInstall

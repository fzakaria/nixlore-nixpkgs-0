From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] gz-cmake: support darwin
Date: Tue, 31 Mar 2026 08:55:30 +0000
Message-ID: <505237.patch.870a3cf75d93@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/870a3cf75d9344a21af4e0388b971ffdf793e396
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build error has been resolved upstream and the package
builds on darwin, so drop the badPlatforms entry.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/by-name/gz/gz-cmake/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
index 870407517087..bf2b4bf53db8 100644
--- a/pkgs/by-name/gz/gz-cmake/package.nix
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -66,7 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ guelakais ];
-    badPlatforms = lib.platforms.darwin; # hard replicable building error
+    maintainers = with lib.maintainers; [
+      guelakais
+      taylorhoward92
+    ];
   };
 })

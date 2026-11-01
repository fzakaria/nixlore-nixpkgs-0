From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] super-slicer: reorder dependencies
Date: Sun, 01 Nov 2026 15:21:32 +0000
Message-ID: <581801.patch.72dbc748d707@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/72dbc748d707bffe5eaf9f77a2c96877a09ba19d
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the unconditional dependencies together in the package definition.
---
 pkgs/by-name/su/super-slicer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/super-slicer/package.nix b/pkgs/by-name/su/super-slicer/package.nix
index 568a5469936f..a3a74ef04580 100644
--- a/pkgs/by-name/su/super-slicer/package.nix
+++ b/pkgs/by-name/su/super-slicer/package.nix
@@ -149,9 +149,9 @@ let
         hicolor-icon-theme
         libx11
         webkitgtk_4_1
+        libspnav
       ]
-      ++ lib.optional withSystemd systemdLibs
-      ++ [ libspnav ];
+      ++ lib.optional withSystemd systemdLibs;
 
       strictDeps = true;
 

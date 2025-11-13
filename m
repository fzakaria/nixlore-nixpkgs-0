From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxwitness-client: fix build
Date: Thu, 13 Nov 2025 14:07:10 +0000
Message-ID: <461257.patch.0a042c46a1db@nixpkgs.nixlore.dev>
In-Reply-To: <461257@nixpkgs.nixlore.dev>
References: <461257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461257/commits/0a042c46a1dbda19746d1274b22e441882072ecf
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like qtwayland 6.10 does not provide
libQt6WaylandEglClientHwIntegration.so.6 anymore, so we now ignore the
dependency, because the application seems to work fine without it
(tested on wayland).
---
 pkgs/by-name/nx/nxwitness-client/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
index 741eb0f8dc7b..3087b24c8ac0 100644
--- a/pkgs/by-name/nx/nxwitness-client/package.nix
+++ b/pkgs/by-name/nx/nxwitness-client/package.nix
@@ -75,6 +75,10 @@ let
       dpkg
     ];
 
+    autoPatchelfIgnoreMissingDeps = [
+      "libQt6WaylandEglClientHwIntegration.so.6"
+    ];
+
     dontUnpack = true;
     dontWrapQtApps = true;
 

From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espanso-wayland: fix eval on darwin
Date: Sun, 20 Jul 2025 15:00:02 +0000
Message-ID: <426955.patch.d4d9b88078b0@nixpkgs.nixlore.dev>
In-Reply-To: <426955@nixpkgs.nixlore.dev>
References: <426955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426955/commits/d4d9b88078b0c10cc18618a0998ea9566fbed408
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is no support for wayland on darwin, just make
`espanso-wayland` the same as `espanso` on that platform.

That's better than throwing an assertion error, which breaks CI (or
requires ugly workarounds, which we want to get rid of).
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4de8052eb06f..6185366c8a2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2128,7 +2128,7 @@ with pkgs;
 
   espanso-wayland = espanso.override {
     x11Support = false;
-    waylandSupport = true;
+    waylandSupport = !stdenv.hostPlatform.isDarwin;
   };
 
   f3d_egl = f3d.override { vtk_9 = vtk_9_egl; };

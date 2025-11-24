From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bottles: add support for wine-wayland
Date: Mon, 24 Nov 2025 19:13:59 +0000
Message-ID: <464657.patch.acff77306f17@nixpkgs.nixlore.dev>
In-Reply-To: <464657@nixpkgs.nixlore.dev>
References: <464657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464657/commits/acff77306f17481e7c3f99e35ebed87ea7a0e447
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 26e448ddffbc..f9ff26adcf71 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -54,6 +54,11 @@ let
             gst-plugins-bad
             gst-libav
           ];
+        waylandDeps =
+          pkgs: with pkgs; [
+            libxkbcommon
+            wayland
+          ];
       in
       pkgs:
       with pkgs;
@@ -106,7 +111,8 @@ let
       ]
       ++ xorgDeps pkgs
       ++ gstreamerDeps pkgs
-      ++ extraLibraries pkgs;
+      ++ extraLibraries pkgs
+      ++ waylandDeps pkgs;
   };
 in
 symlinkJoin {

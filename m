From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] virglrenderer: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:35 +0000
Message-ID: <573073.patch.855c347dee4b@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/855c347dee4b17f22d1f9140942785f9e4b731ab
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index 34baba6b2676..7f72713a5dd2 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   pkg-config,
-  buildPackages,
+  python3,
   libGLU,
   libepoxy,
   libx11,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    (buildPackages.python3.withPackages (ps: [
+    (python3.withPackages (ps: [
       ps.pyyaml
     ]))
   ];

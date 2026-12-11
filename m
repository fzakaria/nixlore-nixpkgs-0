From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] yaft: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:59 +0000
Message-ID: <600701.patch.067b0163c8e2@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/067b0163c8e2dec54c5916c1cd4c115c20479e7e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaft/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yaft/package.nix b/pkgs/by-name/ya/yaft/package.nix
index e697aa1f3d84..deba47779ef7 100644
--- a/pkgs/by-name/ya/yaft/package.nix
+++ b/pkgs/by-name/ya/yaft/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   ncurses,
 }:
 
@@ -21,7 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0l1ig8wm545kpn4l7186rymny83jkahnjim290wsl7hsszfq1ckd";
   };
 
-  buildInputs = [ ncurses ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    ncurses # tic
+  ];
+
+  buildInputs = [
+    bashNonInteractive # Shebang of bin/yaft_wall
+  ];
 
   installFlags = [
     "PREFIX=$(out)"

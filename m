From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] minimal-bootstrap.binutils-static: allow configuring targetPlatform
Date: Sat, 28 Nov 2026 08:30:02 +0000
Message-ID: <594495.patch.5ca4997be072@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/5ca4997be0729203a752f215cc8df9c304dc7c1a
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 2 ++
 pkgs/os-specific/linux/minimal-bootstrap/default.nix         | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index f1390cd0a5e3..b23c299b9da9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -2,6 +2,7 @@
   lib,
   buildPlatform,
   hostPlatform,
+  targetPlatform,
   fetchurl,
   bash,
   gcc-buildbuild,
@@ -45,6 +46,7 @@ let
     "--prefix=${placeholder "out"}"
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
+    "--target=${targetPlatform.config}"
 
     "--disable-dependency-tracking"
     "--disable-nls"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index c377cf4d9273..1a980eb9d722 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -65,6 +65,7 @@ lib.makeScope
           gcc = gcc-latest;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
+          targetPlatform = hostPlatform;
         };
 
         bison = callPackage ./bison {

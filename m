From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] sane-backends: enable strictDeps
Date: Sun, 06 Dec 2026 17:28:47 +0000
Message-ID: <598381.patch.b684bfa62466@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/b684bfa624660bafaa282e176107f054a25773c2
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/backends/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index c8b20875b3a1..a394e7217e1a 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   buildPackages,
+  bashNonInteractive,
   gettext,
   pkg-config,
   python3,
@@ -108,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoconf
     autoconf-archive
@@ -120,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     avahi
+    bashNonInteractive # Shebang of sane-config
     libgphoto2
     libjpeg
     libpng

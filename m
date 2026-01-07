From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hdapsd: modernize and update upstream repository URL
Date: Wed, 07 Jan 2026 16:09:21 +0000
Message-ID: <477787.patch.c1029df92a8b@nixpkgs.nixlore.dev>
In-Reply-To: <477787@nixpkgs.nixlore.dev>
References: <477787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477787/commits/c1029df92a8b7e7406ecea1d83e3d0234a59c5d7
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdapsd/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hd/hdapsd/package.nix b/pkgs/by-name/hd/hdapsd/package.nix
index 5cfdb584df85..cdb1b183158d 100644
--- a/pkgs/by-name/hd/hdapsd/package.nix
+++ b/pkgs/by-name/hd/hdapsd/package.nix
@@ -6,13 +6,15 @@
   udevCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hdapsd";
   version = "20250908";
 
-  src = fetchurl {
-    url = "https://github.com/evgeni/hdapsd/releases/download/${version}/hdapsd-${version}.tar.gz";
-    sha256 = "sha256-qENcOFJ9x5CkN72ZkTx/OL+gpwAYJlJomKvAjTklDYQ=";
+  src = fetchFromGitHub {
+    owner = "linux-thinkpad";
+    repo = "hdapsd";
+    tag = finalAttrs.version;
+    hash = "sha256-/62E10fmv8idQFLVLgKkDomhBQk+DOc9167lkVBiRns=";
   };
 
   nativeBuildInputs = [
@@ -31,4 +33,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
-}
+})

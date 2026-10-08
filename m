From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mscp: 0.2.2 -> 0.2.4
Date: Thu, 08 Oct 2026 13:49:09 +0000
Message-ID: <571733.patch.962a28dffdf8@nixpkgs.nixlore.dev>
In-Reply-To: <571733@nixpkgs.nixlore.dev>
References: <571733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571733/commits/962a28dffdf83db5395c88f11b44803251bf7d9f
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mscp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/mscp/package.nix b/pkgs/by-name/ms/mscp/package.nix
index 45cc26a8e241..3dc6cfe43eff 100644
--- a/pkgs/by-name/ms/mscp/package.nix
+++ b/pkgs/by-name/ms/mscp/package.nix
@@ -9,19 +9,19 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mscp";
-  version = "0.2.2";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "upa";
     repo = "mscp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5lX0b3JfjmQh/HlESRMNxqCe2qFRAEZoazysoy252dY=";
+    hash = "sha256-zhLU0H2/ZMbrPHD5ULCi5eheAlzS5v/bb1E16hSSc7E=";
     fetchSubmodules = true;
   };
 
   postPatch = ''
     echo ${lib.escapeShellArg finalAttrs.version} > VERSION
-    patch -d libssh -p1 < patch/libssh-0.10.6-2-g6f1b1e76.patch
+    patch -d libssh -p1 < patch/libssh-0.11.2.patch
   '';
 
   strictDeps = true;

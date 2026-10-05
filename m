From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mscp: 0.2.2 -> 0.2.4
Date: Mon, 05 Oct 2026 11:36:42 +0000
Message-ID: <570478.patch.5f4dc8902370@nixpkgs.nixlore.dev>
In-Reply-To: <570478@nixpkgs.nixlore.dev>
References: <570478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570478/commits/5f4dc890237095298673f363f187451ecbdc84f0
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/upa/mscp/releases/tag/v0.2.3
https://github.com/upa/mscp/releases/tag/v0.2.4

v0.2.3 bumps the vendored libssh to 0.11.2, so postPatch now applies
patch/libssh-0.11.2.patch instead of the 0.10.6 patch.

Assisted-by: Claude Code (claude-opus-5-5)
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

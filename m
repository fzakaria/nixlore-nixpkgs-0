From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libixion: 0.19.0 -> 0.20.0
Date: Sat, 21 Mar 2026 22:14:00 +0000
Message-ID: <502046.patch.6786c4d9bc77@nixpkgs.nixlore.dev>
In-Reply-To: <502046@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046/commits/6786c4d9bc772326b45f06def6b4a8e621469e79
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pin boost to 1_88
---
 pkgs/by-name/li/libixion/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libixion/package.nix b/pkgs/by-name/li/libixion/package.nix
index 3a525d8400b5..0e39b8de19d2 100644
--- a/pkgs/by-name/li/libixion/package.nix
+++ b/pkgs/by-name/li/libixion/package.nix
@@ -4,20 +4,22 @@
   fetchFromGitLab,
   autoreconfHook,
   pkg-config,
-  boost,
+  boost188,
   mdds,
   python3,
 }:
-
+let
+  boost = boost188;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libixion";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitLab {
     owner = "ixion";
     repo = "ixion";
     rev = finalAttrs.version;
-    hash = "sha256-BrexWRaxrLTWuoU62kqws3tlSqVOHecSV5MXc4ZezFs=";
+    hash = "sha256-v72ihA/V21zM2xHe8t5MKYag1RUC9bWGpq7Sr7x+YIw=";
   };
 
   nativeBuildInputs = [

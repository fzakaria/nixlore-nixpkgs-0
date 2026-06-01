From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mp3fs: 1.1.1 -> 1.1.1-unstable-2023-01-29
Date: Mon, 01 Jun 2026 16:07:41 +0000
Message-ID: <526764.patch.855652d14d83@nixpkgs.nixlore.dev>
In-Reply-To: <526764@nixpkgs.nixlore.dev>
References: <526764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526764/commits/855652d14d83420b8ca15d45a207504093a02622
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed in order to be able to cleanly apply a patch in the next commit.

The `postPatch` was made obsolete by https://github.com/khenriks/mp3fs/commit/36d11d387c66037768d536cac855ae54c04438e4.
---
 pkgs/by-name/mp/mp3fs/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mp/mp3fs/package.nix b/pkgs/by-name/mp/mp3fs/package.nix
index f14c129cddd8..d5815c1c0fe5 100644
--- a/pkgs/by-name/mp/mp3fs/package.nix
+++ b/pkgs/by-name/mp/mp3fs/package.nix
@@ -15,21 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mp3fs";
-  version = "1.1.1";
+  version = "1.1.1-unstable-2023-01-29";
 
   src = fetchFromGitHub {
     owner = "khenriks";
     repo = "mp3fs";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dF+DfkNKvYOucS6KjYR1MMGxayM+1HVS8mbmaavmgKM=";
+    rev = "cd2ca80eb3912ff8385e6d537df10d9a768a3a96";
+    hash = "sha256-lueF8fEV+0LQOxf2MhK9dPWkfsTF4nP3PijqjJvDPzo=";
   };
 
-  postPatch = ''
-    substituteInPlace src/mp3fs.cc \
-      --replace-fail "#include <fuse_darwin.h>" "" \
-      --replace-fail "osxfuse_version()" "fuse_version()"
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config

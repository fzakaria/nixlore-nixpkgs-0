From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] conduit: fix reproducibility by not leaking kernel version
Date: Fri, 10 Oct 2025 23:38:50 +0000
Message-ID: <450843.patch.0e05b3947872@nixpkgs.nixlore.dev>
In-Reply-To: <450843@nixpkgs.nixlore.dev>
References: <450843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450843/commits/0e05b394787272aec536aea38942cf43a5e6397b
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Override CMAKE_SYSTEM_VERSION to prevent the build kernel version
from being embedded in the build output. This fixes non-reproducible
builds where CONDUIT_SYSTEM_TYPE would vary between builds
(e.g., "Linux-6.12.47" vs "Linux-6.16.9").

The fix follows the same approach used in Qt6 packages to ensure
reproducible builds across different build environments.

Fixes: #450434
---
 pkgs/by-name/co/conduit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
index 499802a528a2..e5172dd05976 100644
--- a/pkgs/by-name/co/conduit/package.nix
+++ b/pkgs/by-name/co/conduit/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # Don't leak kernel version into the build output for reproducibility
+    "-DCMAKE_SYSTEM_VERSION="
     (lib.cmakeBool "ENABLE_MPI" mpiSupport)
   ];
 

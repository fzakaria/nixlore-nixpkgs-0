From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quesoglc: fix build by disabling system glew
Date: Thu, 11 Jun 2026 06:05:31 +0000
Message-ID: <530605.patch.eaa6948c8f4c@nixpkgs.nixlore.dev>
In-Reply-To: <530605@nixpkgs.nixlore.dev>
References: <530605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530605/commits/eaa6948c8f4cb0a98af1b859ec98bd41264b717f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as:
https://hydra.nixos.org/build/330916076

  ../src/ocontext.h:134:3: error: unknown type name 'GLEWContext'
    134 |   GLEWContext glewContext;      /* GLEW context for OpenGL extensions */
        |   ^~~~~~~~~~~
---
 pkgs/by-name/qu/quesoglc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/quesoglc/package.nix b/pkgs/by-name/qu/quesoglc/package.nix
index 6d093a62ed6f..f569c9367e24 100644
--- a/pkgs/by-name/qu/quesoglc/package.nix
+++ b/pkgs/by-name/qu/quesoglc/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # required for cross builds
   configureFlags = [
+    # system glew is not compatible with chromium-bsu API assumption
+    "--without-glew"
+
     "ac_cv_func_malloc_0_nonnull=yes"
     "ac_cv_func_realloc_0_nonnull=yes"
     "ac_cv_func_memcmp_working=yes"

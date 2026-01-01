From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixVersions.nix_2_28: unbreak builds"
Date: Thu, 01 Jan 2026 19:58:14 +0000
Message-ID: <476006.patch.b238b208d037@nixpkgs.nixlore.dev>
In-Reply-To: <476006@nixpkgs.nixlore.dev>
References: <476006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476006/commits/b238b208d0371ba379836f1b72b88161c388190b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common-meson.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index 08bc79029321..19d3f30fc654 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -174,17 +174,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs --build tests
-  ''
-  # The ability to chmod the root filesystem only exist in filesystem namespacing capable Nix interpreters.
-  # At the time of writing, only Linux can do it.
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    # The build system produces $HOME during the install check phase
-    # and will fail when ran without build user separation.
-    # This will surface as a FIFO synchronization deadlock.
-    # To avoid this, the $HOME directory is barred from being mkdir()
-    # by the build system here.
-    # https://github.com/NixOS/nix/issues/11295
-    chmod 555 /
   '';
 
   preConfigure =

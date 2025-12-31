From: "Raito Bezarius" <raito@lix.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_28: unbreak builds on linux
Date: Wed, 31 Dec 2025 15:57:19 +0000
Message-ID: <475643.patch.9bb47cfb5e48@nixpkgs.nixlore.dev>
In-Reply-To: <475643@nixpkgs.nixlore.dev>
References: <475643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475643/commits/9bb47cfb5e488b6f52d411b369887037d2516e63
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.28 seems to have been unbuildable for a long time due to
https://github.com/NixOS/nix/issues/11295.

This particularly surfaces in advanced CI setups where the store
locations are non standard and build user separation disappears as the
build system seems to be hiding bugs using these features.

Reproducing the issue that this commit fixes can be achieved by running:

$ nix-build '<nixpkgs>' -A nixVersions.nix_2_28 --store /tmp/alt --check

This only fixes Linux builds as they are the only "truly" affected by
this.

This commit can be reverted once upstream fixes this issue.

Change-Id: I55d7adee2dee7c735490f33395ba061c27cf4319
Signed-off-by: Raito Bezarius <raito@lix.systems>
---
 pkgs/tools/package-management/nix/common-meson.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index 19d3f30fc654..08bc79029321 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -174,6 +174,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs --build tests
+  ''
+  # The ability to chmod the root filesystem only exist in filesystem namespacing capable Nix interpreters.
+  # At the time of writing, only Linux can do it.
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # The build system produces $HOME during the install check phase
+    # and will fail when ran without build user separation.
+    # This will surface as a FIFO synchronization deadlock.
+    # To avoid this, the $HOME directory is barred from being mkdir()
+    # by the build system here.
+    # https://github.com/NixOS/nix/issues/11295
+    chmod 555 /
   '';
 
   preConfigure =

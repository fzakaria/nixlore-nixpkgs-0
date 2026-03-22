From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direnv: Disable Cgo to build a static executable
Date: Sun, 22 Mar 2026 22:42:33 +0000
Message-ID: <502331.patch.fce63b53fdbd@nixpkgs.nixlore.dev>
In-Reply-To: <502331@nixpkgs.nixlore.dev>
References: <502331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502331/commits/fce63b53fdbd2bf390ddec2039a00f93c49e6a60
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix segmentation faults happening because of an incompatible libc when setting `LD_LIBRARY_PATH`.

This was originally reported to pyproject.nix in https://github.com/pyproject-nix/pyproject.nix/issues/405 but is a nixpkgs issue.

(cherry picked from commit e9c060893ad966ba8803591a985cfdc10b610ffa)
---
 pkgs/by-name/di/direnv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 255b2b1f3d77..dadf9c26a427 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -25,6 +25,9 @@ buildGoModule rec {
   # we have no bash at the moment for windows
   BASH_PATH = lib.optionalString (!stdenv.hostPlatform.isWindows) "${bash}/bin/bash";
 
+  # Build a static executable to avoid environment runtime impurities
+  env.CGO_ENABLED = 0;
+
   # replace the build phase to use the GNUMakefile instead
   buildPhase = ''
     make BASH_PATH=$BASH_PATH

From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbuculum: fix build with gcc-16
Date: Wed, 30 Sep 2026 16:27:03 +0000
Message-ID: <568724.patch.b1e0f329ecd9@nixpkgs.nixlore.dev>
In-Reply-To: <568724@nixpkgs.nixlore.dev>
References: <568724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568724/commits/b1e0f329ecd9692286742b6f73f48856580341e2
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbuculum/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orbuculum/package.nix b/pkgs/by-name/or/orbuculum/package.nix
index 055a5051937e..2b84e98b0373 100644
--- a/pkgs/by-name/or/orbuculum/package.nix
+++ b/pkgs/by-name/or/orbuculum/package.nix
@@ -39,8 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
-  # fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  # fix build w/ glibc-2.44, gcc-16
+  # unused variables: https://github.com/orbcode/orbuculum/issues/171
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=unused-but-set-variable";
 
   nativeBuildInputs = [
     meson

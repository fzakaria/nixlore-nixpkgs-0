From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alembic: fix reference cycle on darwin
Date: Wed, 26 Aug 2026 02:32:39 +0000
Message-ID: <556601.patch.33b6cb8c7318@nixpkgs.nixlore.dev>
In-Reply-To: <556601@nixpkgs.nixlore.dev>
References: <556601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556601/commits/33b6cb8c73180bab1791e477cda41621312d06bc
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude-Code
---
 pkgs/by-name/al/alembic/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/al/alembic/package.nix b/pkgs/by-name/al/alembic/package.nix
index 43ce605db4c8..a99d19482487 100644
--- a/pkgs/by-name/al/alembic/package.nix
+++ b/pkgs/by-name/al/alembic/package.nix
@@ -52,6 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     "-DConfigPackageLocation=${placeholder "dev"}/lib/cmake/Alembic"
     "-DCMAKE_INSTALL_PREFIX=${placeholder "dev"}"
     "-DQUIET=ON"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Upstream defaults the dylib's install RPATH to $dev/..., embedding a $dev
+    # path in the $lib output and cycling with the CMake config in $dev. Linux
+    # is spared by patchelf --shrink-rpath; Darwin has no such step. Overriding
+    # the (guarded) default to the real lib dir breaks the cycle without a patch.
+    "-DCMAKE_INSTALL_RPATH=${placeholder "lib"}/lib"
   ];
 
   postPatch = ''

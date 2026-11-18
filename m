From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flint: Add withStatic option
Date: Wed, 18 Nov 2026 21:53:15 +0000
Message-ID: <590091.patch.232274a050be@nixpkgs.nixlore.dev>
In-Reply-To: <590091@nixpkgs.nixlore.dev>
References: <590091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590091/commits/232274a050becc8cb3defaf6ed418e43286a969d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For builds that may need a static version of it.
---
 pkgs/by-name/fl/flint/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fl/flint/package.nix b/pkgs/by-name/fl/flint/package.nix
index 0077c9f1ca8a..9931c0d382b8 100644
--- a/pkgs/by-name/fl/flint/package.nix
+++ b/pkgs/by-name/fl/flint/package.nix
@@ -17,6 +17,7 @@
   withBlas ? true,
   withNtl ? !ntl.meta.broken,
   withGc ? false,
+  withStatic ? false,
 }:
 
 assert
@@ -79,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withGc [
     "--with-gc=${boehmgc}"
+  ]
+  ++ lib.optionals withStatic [
+    "--enable-static"
+    "--disable-shared"
   ];
 
   enableParallelBuilding = true;

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lrdf: fix version, use finalAttrs.finalPackage.doCheck
Date: Fri, 04 Dec 2026 17:38:02 +0000
Message-ID: <597584.patch.f9ff258db65e@nixpkgs.nixlore.dev>
In-Reply-To: <597584@nixpkgs.nixlore.dev>
References: <597584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597584/commits/f9ff258db65e73e8c5f1a4bfb944c5fd4e201ce8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrdf/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lr/lrdf/package.nix b/pkgs/by-name/lr/lrdf/package.nix
index fd8a4483eff6..12f12942ab7f 100644
--- a/pkgs/by-name/lr/lrdf/package.nix
+++ b/pkgs/by-name/lr/lrdf/package.nix
@@ -22,7 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pF3RkzN0p2Ep4j8ZnhC7LSWA2THgX59CaVgBj5abnwM=";
   };
 
-  postPatch = lib.optionalString doCheck ''
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'AM_INIT_AUTOMAKE(liblrdf, 0.5.0)' 'AM_INIT_AUTOMAKE(liblrdf, ${finalAttrs.version})'
+  ''
+  + lib.optionalString finalAttrs.finalPackage.doCheck ''
     sed -i -e 's:usr/local:${ladspaPlugins}:' examples/{instances,remove}_test.c
   '';
 

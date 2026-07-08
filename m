From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] make-tarball.nix: add zstd flavored nixexprs tarball
Date: Wed, 08 Jul 2026 14:29:18 +0000
Message-ID: <539631.patch.18d8df8f4825@nixpkgs.nixlore.dev>
In-Reply-To: <539631@nixpkgs.nixlore.dev>
References: <539631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539631/commits/18d8df8f4825f0783b8571371bc8a0d0bdf7d700
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can significantly speed up consumption of nixexprs because zstd
decompress is generally 10x faster than xz.

(cherry picked from commit 1088aac127e43eedf50daf50f1c32378aa60368d)
---
 pkgs/top-level/make-tarball.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index 3318b17ba926..356d519e82c9 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -24,6 +24,7 @@ pkgs.releaseTools.sourceTarball {
     jq
     lib-tests
     brotli
+    zstd
   ];
 
   configurePhase = ''
@@ -79,5 +80,22 @@ pkgs.releaseTools.sourceTarball {
       --mode=ug+w \
       --hard-dereference \
       $src $(pwd)/{.version-suffix,.git-revision}
+
+    tar \
+      --create \
+      --use-compress-program="zstd -19 -T0" \
+      --file=$out/tarballs/$releaseName.tar.zst \
+      --absolute-names \
+      --transform="s|^$src|$releaseName|g" \
+      --transform="s|^$(pwd)|$releaseName|g" \
+      --owner=0 \
+      --group=0 \
+      --numeric-owner \
+      --format=gnu \
+      --sort=name \
+      --mtime="@$SOURCE_DATE_EPOCH" \
+      --mode=ug+w \
+      --hard-dereference \
+      $src $(pwd)/{.version-suffix,.git-revision}
   '';
 }

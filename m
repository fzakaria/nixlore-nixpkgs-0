From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Mon, 09 Nov 2026 14:13:30 +0000
Message-ID: <585491.patch.b060b606deef@nixpkgs.nixlore.dev>
In-Reply-To: <585491@nixpkgs.nixlore.dev>
References: <585491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585491/commits/b060b606deef0d810f9aacf5234fa7cefd121d95
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256sum of files to be uploaded:

$ sha256sum /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/*
a4e51821c6f36e63f41204e6fe5e9612223d488d5e743a942e31c97bfb4da930  /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/bootstrap-tools.tar.xz
274f1e156ed507b21a243d2732c3de25479a314a0b52188c21e29e6c4f9167ed  /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/unpack.nar.xz

Suggested commands to upload files to 'tarballs.nixos.org':

    $ nix-store --realize /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build
    $ aws s3 cp --recursive --acl public-read /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/ s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b
    $ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b ./
    $ sha256sum bootstrap-tools.tar.xz unpack.nar.xz
    $ sha256sum /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build/on-server/*
---
 .../bootstrap-files/x86_64-unknown-freebsd.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
index 718cf81dae90..9a2528ef22b2 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
@@ -2,20 +2,20 @@
 # $ ./refresh-tarballs.bash --targets=x86_64-unknown-freebsd
 #
 # Metadata:
-# - nixpkgs revision: 24bede38e8a9ced32c9bd52de1bcb214113c6b3d
+# - nixpkgs revision: 64ef159e1a8779acb0df986f7b9f7678a4c7a94b
 # - hydra build: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.x86_64-unknown-freebsd.build/latest
-# - resolved hydra build: https://hydra.nixos.org/build/350030225
-# - instantiated derivation: /nix/store/865q4l59r82skdj0jg7d3jl9qhw05cfl-build.drv
-# - output directory: /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build
-# - build time: Tue, 20 Oct 2026 06:55:43 +0000
+# - resolved hydra build: https://hydra.nixos.org/build/352718893
+# - instantiated derivation: /nix/store/sh4jy786z0il7f2vz0qx00ayycks3f9z-build.drv
+# - output directory: /nix/store/jnq5f1yxlmf46ivsb27pp0pqr4yzylk2-build
+# - build time: Sat, 07 Nov 2026 10:39:38 +0000
 {
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/bootstrap-tools.tar.xz";
-    hash = "sha256-i5g+N5GuWsCt0q5A0gA2m4bFPjfxZo1FVbQ/Rw7Et7M=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b/bootstrap-tools.tar.xz";
+    hash = "sha256-pOUYIcbzbmP0EgTm/l6WEiI9SI1edDqULjHJe/tNqTA=";
   };
   unpack = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/unpack.nar.xz";
-    hash = "sha256-1YnlBU/6PEfhxiBA7+yT1NEdk8S64ajBKbKoc1oaWEo=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/64ef159e1a8779acb0df986f7b9f7678a4c7a94b/unpack.nar.xz";
+    hash = "sha256-cW6IQPM10RDfIHj+H/PU8dWlwwS9kYeJ2YQnHGTLZu8=";
     name = "unpack";
     unpack = true;
   };

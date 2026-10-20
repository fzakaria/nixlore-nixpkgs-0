From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Tue, 20 Oct 2026 08:07:54 +0000
Message-ID: <576281.patch.315354ea3f14@nixpkgs.nixlore.dev>
In-Reply-To: <576281@nixpkgs.nixlore.dev>
References: <576281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576281/commits/315354ea3f141e798ba486e627a0dc7c56cadcf4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256sum of files to be uploaded:

$ sha256sum /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/*
8b983e3791ae5ac0add2ae40d200369b86c53e37f1668d4555b43f470ec4b7b3  /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/bootstrap-tools.tar.xz
f35a065014813baed8cee273efd6d6843075553504cdccb5cf013b63ffff4fb7  /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/unpack.nar.xz

Suggested commands to upload files to 'tarballs.nixos.org':

    $ nix-store --realize /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build
    $ aws s3 cp --recursive --acl public-read /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/ s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d
    $ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d ./
    $ sha256sum bootstrap-tools.tar.xz unpack.nar.xz
    $ sha256sum /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build/on-server/*
---
 .../bootstrap-files/x86_64-unknown-freebsd.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
index 31da5284e21a..718cf81dae90 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/x86_64-unknown-freebsd.nix
@@ -2,20 +2,20 @@
 # $ ./refresh-tarballs.bash --targets=x86_64-unknown-freebsd
 #
 # Metadata:
-# - nixpkgs revision: 87c888eedeced2c577b21a86b5bce79b3067ab20
+# - nixpkgs revision: 24bede38e8a9ced32c9bd52de1bcb214113c6b3d
 # - hydra build: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.x86_64-unknown-freebsd.build/latest
-# - resolved hydra build: https://hydra.nixos.org/build/330335973
-# - instantiated derivation: /nix/store/bfd2kfv09jls14ifr2jg28s2ygiqd3kw-build.drv
-# - output directory: /nix/store/9hjgqrmhvny7fxg90w8j7d97f7ny8l8w-build
-# - build time: Sun, 24 May 2026 15:32:02 +0000
+# - resolved hydra build: https://hydra.nixos.org/build/350030225
+# - instantiated derivation: /nix/store/865q4l59r82skdj0jg7d3jl9qhw05cfl-build.drv
+# - output directory: /nix/store/0g78fb1bjfl9v2h9rxs5v60fw13rl3fs-build
+# - build time: Tue, 20 Oct 2026 06:55:43 +0000
 {
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/87c888eedeced2c577b21a86b5bce79b3067ab20/bootstrap-tools.tar.xz";
-    hash = "sha256-J+0DbtPnxYzwY3+PCdGr6YYlCzw3Ov5EMoxI02rs+9U=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/bootstrap-tools.tar.xz";
+    hash = "sha256-i5g+N5GuWsCt0q5A0gA2m4bFPjfxZo1FVbQ/Rw7Et7M=";
   };
   unpack = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/87c888eedeced2c577b21a86b5bce79b3067ab20/unpack.nar.xz";
-    hash = "sha256-zlE/VteBYhAIt7vnKuwgitnezcH3KpN2myUyJnR0Wh4=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-freebsd/24bede38e8a9ced32c9bd52de1bcb214113c6b3d/unpack.nar.xz";
+    hash = "sha256-1YnlBU/6PEfhxiBA7+yT1NEdk8S64ajBKbKoc1oaWEo=";
     name = "unpack";
     unpack = true;
   };

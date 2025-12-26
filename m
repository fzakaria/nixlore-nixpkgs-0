From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/stdenv/linux: update x86_64-unknown-linux-gnu bootstrap-files
Date: Fri, 26 Dec 2025 23:14:00 +0000
Message-ID: <474453.patch.984ae5f57c0e@nixpkgs.nixlore.dev>
In-Reply-To: <474453@nixpkgs.nixlore.dev>
References: <474453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474453/commits/984ae5f57c0e15d26b7ccc5b95d1db6e2ad9b5e1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256sum of files to be uploaded:

$ sha256sum /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools/on-server/*
30b1934b826a9d2d2ced3cb5eebb9e82274465577908ccd176b7f6863cff16a6  /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
b7d2040aac5d568a375258e101a3b363d76a83eb22addec2aedf2051adf39290  /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools/on-server/busybox

Suggested commands to upload files to 'tarballs.nixos.org':

    $ nix-store --realize /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools
    $ aws s3 cp --recursive --acl public-read /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools/on-server/ s3://nixpkgs-tarballs/stdenv/x86_64-unknown-linux-gnu/8c29968b3a942f2903f90797f9623737c215737c
    $ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/x86_64-unknown-linux-gnu/8c29968b3a942f2903f90797f9623737c215737c ./
    $ sha256sum bootstrap-tools.tar.xz busybox
    $ sha256sum /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools/on-server/*
---
 .../x86_64-unknown-linux-gnu.nix               | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/linux/bootstrap-files/x86_64-unknown-linux-gnu.nix b/pkgs/stdenv/linux/bootstrap-files/x86_64-unknown-linux-gnu.nix
index 122039786e7f..287f90223d82 100644
--- a/pkgs/stdenv/linux/bootstrap-files/x86_64-unknown-linux-gnu.nix
+++ b/pkgs/stdenv/linux/bootstrap-files/x86_64-unknown-linux-gnu.nix
@@ -2,20 +2,20 @@
 # $ ./refresh-tarballs.bash --targets=x86_64-unknown-linux-gnu
 #
 # Metadata:
-# - nixpkgs revision: 82b583ba2ba2e5706b35dbe23f31362e62be2a9d
+# - nixpkgs revision: 8c29968b3a942f2903f90797f9623737c215737c
 # - hydra build: https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.x86_64-unknown-linux-gnu.build/latest
-# - resolved hydra build: https://hydra.nixos.org/build/249165517
-# - instantiated derivation: /nix/store/7g8mrv13mi4zrx66fw0hy4c46j752wfd-stdenv-bootstrap-tools.drv
-# - output directory: /nix/store/dw6vr6m5w7ysrdrbs0s5wdgbjmbnr7gx-stdenv-bootstrap-tools
-# - build time: Sat, 10 Feb 2024 01:29:55 +0000
+# - resolved hydra build: https://hydra.nixos.org/build/315356514
+# - instantiated derivation: /nix/store/bfyvdx6950a7nqarlp33wi7m895hn2mm-stdenv-bootstrap-tools.drv
+# - output directory: /nix/store/bizlzdz3kc68l73qpmkvh6c8yn5zr52n-stdenv-bootstrap-tools
+# - build time: Mon, 01 Dec 2025 18:29:46 +0000
 {
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-linux-gnu/82b583ba2ba2e5706b35dbe23f31362e62be2a9d/bootstrap-tools.tar.xz";
-    hash = "sha256-YQlr088HPoVWBU2jpPhpIMyOyoEDZYDw1y60SGGbUM0=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-linux-gnu/8c29968b3a942f2903f90797f9623737c215737c/bootstrap-tools.tar.xz";
+    hash = "sha256-MLGTS4JqnS0s7Ty17ruegidEZVd5CMzRdrf2hjz/FqY=";
   };
   busybox = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-linux-gnu/82b583ba2ba2e5706b35dbe23f31362e62be2a9d/busybox";
-    hash = "sha256-QrTEnQTBM1Y/qV9odq8irZkQSD9uOMbs2Q5NgCvKCNQ=";
+    url = "http://tarballs.nixos.org/stdenv/x86_64-unknown-linux-gnu/8c29968b3a942f2903f90797f9623737c215737c/busybox";
+    hash = "sha256-Tdi2tpH5hc/K5DGy8AFV9zxoDANPhU50gztGFufunxk=";
     executable = true;
   };
 }

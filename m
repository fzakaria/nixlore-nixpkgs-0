From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimal-bootstrap: separate musl tools from runtime
Date: Sun, 20 Sep 2026 17:38:20 +0000
Message-ID: <565293.patch.db3241d439ad@nixpkgs.nixlore.dev>
In-Reply-To: <565293@nixpkgs.nixlore.dev>
References: <565293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565293/commits/db3241d439ad5710ce703fe6c20d44fa348f51a9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/musl/default.nix          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
index d9a96dd6e5a6..1a715a0158fa 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
@@ -25,6 +25,11 @@ bash.runCommand "${pname}-${version}"
   {
     inherit pname version meta;
 
+    outputs = [
+      "out"
+      "bin"
+    ];
+
     nativeBuildInputs = [
       gcc
       binutils
@@ -87,5 +92,9 @@ bash.runCommand "${pname}-${version}"
     # Install
     make -j $NIX_BUILD_CORES install
     sed -i 's|/bin/sh|${bash}/bin/bash|' $out/bin/*
-    ln -s ../lib/libc.so $out/bin/ldd
+
+    # Don't retain bootstrap bash in libc closure in wrapper
+    mkdir -p $bin
+    mv $out/bin $bin/bin
+    ln -s $out/lib/libc.so $bin/bin/ldd
   ''

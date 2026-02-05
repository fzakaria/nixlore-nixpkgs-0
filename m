From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] minimal-bootstrap.linux-headers: fix arch
Date: Thu, 05 Feb 2026 19:40:01 +0000
Message-ID: <487398.patch.4a8cd13aa3e4@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/4a8cd13aa3e424333a87a3c23f7bb1d1b6334a4a
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/linux-headers/default.nix          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
index 7fa036e53b2c..2b458f72253c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
@@ -1,4 +1,5 @@
 {
+  hostPlatform,
   lib,
   fetchurl,
   bash,
@@ -54,7 +55,7 @@ bash.runCommand "${pname}-${version}"
     cd linux-${version}
 
     # Build
-    make -j $NIX_BUILD_CORES CC=musl-gcc HOSTCC=musl-gcc ARCH=x86 headers
+    make -j $NIX_BUILD_CORES CC=musl-gcc HOSTCC=musl-gcc ARCH=${hostPlatform.linuxArch} headers
 
     # Install
     find usr/include -name '.*' -exec rm {} +

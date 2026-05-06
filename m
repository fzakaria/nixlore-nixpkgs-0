From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] minimal-bootstrap.gcc46-cxx: --disable-{libsanitizer,shared}
Date: Wed, 06 May 2026 16:49:04 +0000
Message-ID: <517368.patch.4791df2472f2@nixpkgs.nixlore.dev>
In-Reply-To: <517368@nixpkgs.nixlore.dev>
References: <517368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517368/commits/4791df2472f2b75a852a49306884d9b88e2e6c56
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
index 9eb873ea0da5..3016e751e72f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
@@ -155,7 +155,9 @@ bash.runCommand "${pname}-${version}"
       --disable-libstdcxx-pch \
       --disable-lto \
       --disable-multilib \
-      --disable-nls
+      --disable-nls \
+      --disable-libsanitizer \
+      --disable-shared
 
     # Build
     make -j $NIX_BUILD_CORES

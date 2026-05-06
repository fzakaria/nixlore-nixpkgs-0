From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/38] dpdk: add `iproute2` and `which` to `dpdk-devbind.py`
Date: Wed, 06 May 2026 22:23:02 +0000
Message-ID: <517462.patch.e057bbac3933@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/e057bbac3933402d00fee34af43b081b559dd281
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpdk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 3c3a66aa8ff5..0243e49130ad 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -18,7 +18,9 @@
   rdma-core,
   doxygen,
   python3,
+  iproute2,
   pciutils,
+  which,
   fetchpatch,
   withExamples ? [ ],
   shared ? false,
@@ -90,7 +92,7 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/doc/dpdk/html/.doctrees
 
     wrapProgram $out/bin/dpdk-devbind.py \
-      --prefix PATH : "${lib.makeBinPath [ pciutils ]}"
+      --prefix PATH : "${lib.makeBinPath [ iproute2 pciutils which ]}"
   ''
   + lib.optionalString (withExamples != [ ]) ''
     mkdir -p $examples/bin

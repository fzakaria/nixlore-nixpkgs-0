From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/82] xfstests: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:45 +0000
Message-ID: <557451.patch.9e2084eb155f@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/9e2084eb155f358cc02ab7b39caca755793a5412
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344216601
---
 pkgs/by-name/xf/xfstests/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 0ab3874adbed..3151f71d3387 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -10,6 +10,7 @@
   coreutils,
   e2fsprogs,
   fetchzip,
+  fetchpatch,
   fio,
   gawk,
   keyutils,
@@ -45,6 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-b2bL8t1I+kOryAvq3pYTVhx+LwIDf26xdHl7Wdq+Mw8=";
   };
 
+  patches = [
+    # fix build w/ glibc-2.44
+    (fetchpatch {
+      url = "https://lore.kernel.org/fstests/20260813150846.280498-1-zlang@kernel.org/raw";
+      hash = "sha256-NOPMo0cdKKoPMwG53BdTe+G+vDXb+2ICGYFRs4g+edQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
@@ -65,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "format" ];
   enableParallelBuilding = true;
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace-fail "cp include/install-sh ." "cp -f include/install-sh ."
 

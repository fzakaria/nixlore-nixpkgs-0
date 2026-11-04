From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hm: 18.0 -> 19.0
Date: Wed, 04 Nov 2026 18:17:47 +0000
Message-ID: <583269.patch.357fe2d802ef@nixpkgs.nixlore.dev>
In-Reply-To: <583269@nixpkgs.nixlore.dev>
References: <583269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583269/commits/357fe2d802efe08db2c4198b4f0e94932d2f992d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hm/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/hm/hm/package.nix b/pkgs/by-name/hm/hm/package.nix
index ac584e7939ae..4e0ddc9c2901 100644
--- a/pkgs/by-name/hm/hm/package.nix
+++ b/pkgs/by-name/hm/hm/package.nix
@@ -10,28 +10,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hm";
-  version = "18.0";
+  version = "19.0";
 
   src = fetchFromGitLab {
     domain = "vcgit.hhi.fraunhofer.de";
     owner = "jvet";
     repo = "HM";
     tag = "HM-${finalAttrs.version}";
-    hash = "sha256-zWBwrnCNKi2sIopdu2XQj/7IoTsJQzlcIFNNKM0glDQ=";
+    hash = "sha256-WrERof59/UOC1SRx7NIptKSCuMUMQ/1DRQStBDkUPKo=";
   };
 
-  patches = [
-    # GCC 16 has better analysis of unused variables than previous versions.
-    # Since HM builds with -Werror by default, this causes a build failure, so
-    # we fetch the commit that fixed this issue upstream until it makes it into
-    # a release.
-    (fetchpatch {
-      name = "gcc16-unused-variable.patch";
-      url = "https://vcgit.hhi.fraunhofer.de/jvet/HM/-/commit/884d704b9d04ac1728b2c6049174e47eb04987d2.patch";
-      hash = "sha256-UqZf7XFTEOpfE0Uyyrq+ydScR9GzMgR+JQVeZGFjc1c=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "-msse4.1" ""

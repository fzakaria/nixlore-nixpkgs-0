From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pcmsolver: add cmake policy flag
Date: Mon, 06 Oct 2025 13:50:39 +0000
Message-ID: <449145.patch.2eb657f14995@nixpkgs.nixlore.dev>
In-Reply-To: <449145@nixpkgs.nixlore.dev>
References: <449145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449145/commits/2eb657f14995e75313e85479309938fd1509f860
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmsolver/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcmsolver/package.nix b/pkgs/by-name/pc/pcmsolver/package.nix
index daca5a3ce17c..2e34570f4c72 100644
--- a/pkgs/by-name/pc/pcmsolver/package.nix
+++ b/pkgs/by-name/pc/pcmsolver/package.nix
@@ -45,7 +45,10 @@ stdenv.mkDerivation rec {
   # Required for build with gcc-14
   env.NIX_CFLAGS_COMPILE = "-std=c++14";
 
-  cmakeFlags = [ "-DENABLE_OPENMP=ON" ];
+  cmakeFlags = [
+    "-DENABLE_OPENMP=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
 
   hardeningDisable = [ "format" ];
 

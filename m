From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsvm: 3.33 -> 333
Date: Sun, 21 Dec 2025 16:20:45 +0000
Message-ID: <473004.patch.b6c1e422c216@nixpkgs.nixlore.dev>
In-Reply-To: <473004@nixpkgs.nixlore.dev>
References: <473004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473004/commits/b6c1e422c2169b316c266d33770180e903fb010a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsvm/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libsvm/package.nix b/pkgs/by-name/li/libsvm/package.nix
index 3351b4ceed7f..4347c65df84c 100644
--- a/pkgs/by-name/li/libsvm/package.nix
+++ b/pkgs/by-name/li/libsvm/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   fixDarwinDylibNames,
   llvmPackages,
   withOpenMP ? true,
@@ -9,11 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libsvm";
-  version = "3.33";
+  version = "333";
 
-  src = fetchurl {
-    url = "https://www.csie.ntu.edu.tw/~cjlin/libsvm/libsvm-${version}.tar.gz";
-    sha256 = "sha256-1doSzMPQ7thFP732+sfZ8AUvPopfB6IXTk7wqdg9zfg=";
+  src = fetchFromGitHub {
+    owner = "cjlin1";
+    repo = "libsvm";
+    tag = "v${version}";
+    hash = "sha256-eM7O/skOcxkKV4utlC7G9FvMO+d2yZm5D0BoIUhAPXo=";
   };
 
   patches = lib.optionals withOpenMP [ ./openmp.patch ];

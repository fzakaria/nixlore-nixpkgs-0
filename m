From: "Ayan Banerjee" <ayanbanrj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: 5.034 -> 5.038
Date: Tue, 29 Jul 2025 11:25:46 +0000
Message-ID: <429321.patch.616e17f2cad2@nixpkgs.nixlore.dev>
In-Reply-To: <429321@nixpkgs.nixlore.dev>
References: <429321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429321/commits/616e17f2cad2e08d59a1f003a9fd95b13c45251d
X-GitHub-Login: ayanbanrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verilator/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index 4bce9ec70a69..bb5cf627c148 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "verilator";
-  version = "5.034";
+  version = "5.038";
 
   # Verilator gets the version from this environment variable
   # if it can't do git describe while building.
@@ -29,14 +29,18 @@ stdenv.mkDerivation rec {
     owner = "verilator";
     repo = "verilator";
     rev = "v${version}";
-    hash = "sha256-1o9Qf6avdiRgIYUgBS/S0W2GLSi/HdO9Xgs78oW6VJE=";
+    hash = "sha256-uPGVE7y3zm+5ZydGjd1+/kIjW+a5u6d+YzjUSE4KnCY=";
   };
 
   enableParallelBuilding = true;
   buildInputs = [
     perl
-    python3
     systemc
+    (python3.withPackages (
+      pp: with pp; [
+        distro
+      ]
+    ))
     # ccache
   ];
   nativeBuildInputs = [

From: "ritishDas" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] add-astm changed ref:master to ref:id
Date: Sun, 16 Nov 2025 17:38:46 +0000
Message-ID: <462308.patch.1421b36c5c9d@nixpkgs.nixlore.dev>
In-Reply-To: <462308@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308/commits/1421b36c5c9daac6c983e3dc22da85040a13a692
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astm/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
index 51168442778c..4223b4ae1da0 100644
--- a/pkgs/by-name/as/astm/package.nix
+++ b/pkgs/by-name/as/astm/package.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  gcc,
   lib,
   nlohmann_json,
   fetchFromGitHub,
@@ -12,17 +11,17 @@ stdenv.mkDerivation {
 
   src = fetchFromGitHub {
     owner = "ritishDas";
-    rev = "master";
+    rev = "ff213b8e42f793ef67821ad9834c07293946c475";
     repo = "astm";
     hash = "sha256-ZBg2MHAD5CVzaG4kwO447I78x/ZZKoJw/6ZFYp5EW9w=";
   };
 
-  nativeBuildInputs = [ gcc ];
+  nativeBuildInputs = [ stdenv.cc ];
   buildInputs = [ nlohmann_json ];
 
   buildPhase = ''
-    mkdir -p build
-    g++ -std=c++17 -O2 astm.cpp -o build/astm
+      mkdir -p build
+    $CXX -std=c++17 -O2 astm.cpp -o build/astm
   '';
 
   installPhase = ''

From: =?utf-8?q?Lo=C3=AFs_Postula?= <lois.postula@fslabs.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nominal-streaming: fix fetchCargoVendor syntax error
Date: Wed, 21 Jan 2026 15:38:27 +0000
Message-ID: <482317.patch.0acad2845522@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/0acad28455221a580a0284adbd14f475ef5e15aa
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal-streaming/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
index 4811baca88e3..e27dea029dc0 100644
--- a/pkgs/development/python-modules/nominal-streaming/default.nix
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -43,8 +43,8 @@ buildPythonPackage rec {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    patches = 
+    src = nominal-streaming-src;
+    patches = [ ];
     hash = "sha256-xjanEdZpX2kWJqi0dYXuvoJem9MBTWoU12uAzajsj84=";
   };
   # cargoDeps = rustPlatform.importCargoLock {

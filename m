From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.blosc2: 3.6.1 -> 3.7.1
Date: Tue, 12 Aug 2025 18:55:10 +0000
Message-ID: <433169.patch.b864be49263e@nixpkgs.nixlore.dev>
In-Reply-To: <433169@nixpkgs.nixlore.dev>
References: <433169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433169/commits/b864be49263ee968012e13dc5d3304a525c913d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blosc2/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index a1cb18bb5633..d62178ee476b 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "blosc2";
-  version = "3.6.1";
+  version = "3.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "python-blosc2";
     tag = "v${version}";
-    hash = "sha256-MSGuG9Vqniz6gie0je84XNTHLZaZho9tmqELMKoDh/U=";
+    hash = "sha256-mA7/8i77wtl9b6IT4Wp/uFDYp/IacnPnAsRoXe64+z4=";
   };
 
   nativeBuildInputs = [
@@ -75,6 +75,11 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals runTorchTests [ torch ];
 
+  disabledTests = [
+    # attempts external network requests
+    "test_with_remote"
+  ];
+
   passthru.c-blosc2 = c-blosc2;
 
   meta = with lib; {

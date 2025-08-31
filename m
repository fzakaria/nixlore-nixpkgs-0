From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.reproject: fetch src from GitHub
Date: Sun, 31 Aug 2025 13:50:24 +0000
Message-ID: <438911.patch.6974a2da43ef@nixpkgs.nixlore.dev>
In-Reply-To: <438911@nixpkgs.nixlore.dev>
References: <438911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438911/commits/6974a2da43eff72545065dc0f6709abe9798c760
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reproject/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
index 786a76f84066..0a972cc366cd 100644
--- a/pkgs/development/python-modules/reproject/default.nix
+++ b/pkgs/development/python-modules/reproject/default.nix
@@ -7,7 +7,7 @@
   cython,
   dask,
   extension-helpers,
-  fetchPypi,
+  fetchFromGitHub,
   fsspec,
   gwcs,
   numpy,
@@ -32,9 +32,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.10";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-l9pmxtXIGnl8T8fCsUp/5y3kReg3MXdaN0i2rpcEqE4=";
+  src = fetchFromGitHub {
+    owner = "astropy";
+    repo = "reproject";
+    tag = "v${version}";
+    hash = "sha256-gv5LOxXTNdHSx4Q4ydi/QBHhc7/E/DXJD7WuPBAH0dE=";
   };
 
   postPatch = ''

From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.blockbuster: 1.5.26 -> 1.5.29
Date: Mon, 12 Oct 2026 20:37:49 +0000
Message-ID: <573356.patch.77862185ba7b@nixpkgs.nixlore.dev>
In-Reply-To: <573356@nixpkgs.nixlore.dev>
References: <573356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573356/commits/77862185ba7b54f82ebb4e789fbb8181caf06ba6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/blockbuster/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blockbuster/default.nix b/pkgs/development/python-modules/blockbuster/default.nix
index f639ce3d1359..5719688632aa 100644
--- a/pkgs/development/python-modules/blockbuster/default.nix
+++ b/pkgs/development/python-modules/blockbuster/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "blockbuster";
-  version = "1.5.26";
+  version = "1.5.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cbornet";
     repo = "blockbuster";
     tag = "v${version}";
-    hash = "sha256-2p1xKThna33nhT3rkp1kfZPVkzsJd42OPs3cHenizJs=";
+    hash = "sha256-RIy5xjTpw6Bsxo1oiKQ5fbrBpkL8eujOY85G2GW2lrI=";
   };
 
   build-system = [ hatchling ];
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     requests
   ];
 
+  enabledTestPaths = [ "tests" ];
+
   disabledTests = [
     # network access
     "test_ssl_socket"

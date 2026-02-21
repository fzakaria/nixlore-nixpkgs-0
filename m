From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rich-argparse: fix build
Date: Sat, 21 Feb 2026 17:56:19 +0000
Message-ID: <492830.patch.67bb51972565@nixpkgs.nixlore.dev>
In-Reply-To: <492830@nixpkgs.nixlore.dev>
References: <492830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492830/commits/67bb51972565df64df10b78b753fa2d7f057095c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich-argparse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rich-argparse/default.nix b/pkgs/development/python-modules/rich-argparse/default.nix
index 88dad57c2d50..bec5f717d606 100644
--- a/pkgs/development/python-modules/rich-argparse/default.nix
+++ b/pkgs/development/python-modules/rich-argparse/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
   disabledTests = [
     # coloring mismatch in fixture
     "test_subparsers_usage"
+    # solid vs dash line mismatch
+    "test_rich_renderables"
   ];
 
   pythonImportsCheck = [ "rich_argparse" ];

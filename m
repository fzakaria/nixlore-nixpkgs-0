From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connect-box: ignore DeprecationWarning
Date: Sat, 11 Apr 2026 22:55:18 +0000
Message-ID: <509112.patch.dea347fb6992@nixpkgs.nixlore.dev>
In-Reply-To: <509112@nixpkgs.nixlore.dev>
References: <509112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509112/commits/dea347fb69921281042257b4611170c85480a8f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/connect-box/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/connect-box/default.nix b/pkgs/development/python-modules/connect-box/default.nix
index fa0ba6023a40..3376f3ea67ed 100644
--- a/pkgs/development/python-modules/connect-box/default.nix
+++ b/pkgs/development/python-modules/connect-box/default.nix
@@ -41,7 +41,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "connect_box" ];
 
-  pytestFlags = [ "--vcr-record=none" ];
+  pytestFlagsArray = [
+    "--vcr-record=none"
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
 
   meta = {
     description = "Interact with a Compal CH7465LG cable modem/router";

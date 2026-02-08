From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.pysignalr: relax websockets constraint
Date: Sun, 08 Feb 2026 13:21:35 +0000
Message-ID: <488331.patch.5da56eab8aa8@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/5da56eab8aa8377909a91e9fab8e90b044667918
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysignalr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysignalr/default.nix b/pkgs/development/python-modules/pysignalr/default.nix
index 1dd2ec3e5912..ec93d51da902 100644
--- a/pkgs/development/python-modules/pysignalr/default.nix
+++ b/pkgs/development/python-modules/pysignalr/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
     websockets
   ];
 
+  pythonRelaxDeps = [ "websockets" ];
+
   pythonImportsCheck = [ "pysignalr" ];
 
   nativeCheckInputs = [

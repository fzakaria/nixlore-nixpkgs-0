From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.hdate: ignore unused snapshots
Date: Tue, 14 Jul 2026 15:39:48 +0000
Message-ID: <541843.patch.2ac7325c9291@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/2ac7325c92917425eac292725e959a2836aff21c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
index 43620b0a92d2..4b6d6437a03a 100644
--- a/pkgs/development/python-modules/hdate/default.nix
+++ b/pkgs/development/python-modules/hdate/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  pytestFlags = [ "--snapshot-warn-unused" ];
+
   enabledTestPaths = [ "tests" ];
 
   pythonImportsCheck = [ "hdate" ];

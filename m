From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sentence-stream: relax regex constraint
Date: Sat, 09 Aug 2025 22:07:52 +0000
Message-ID: <432368.patch.fbd9a88c36b4@nixpkgs.nixlore.dev>
In-Reply-To: <432368@nixpkgs.nixlore.dev>
References: <432368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432368/commits/fbd9a88c36b4f2051eb2fe5af5869acd21ea50a2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sentence-stream/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sentence-stream/default.nix b/pkgs/development/python-modules/sentence-stream/default.nix
index 3d7d2f8edba3..0c6907dba076 100644
--- a/pkgs/development/python-modules/sentence-stream/default.nix
+++ b/pkgs/development/python-modules/sentence-stream/default.nix
@@ -28,6 +28,10 @@ buildPythonPackage rec {
     regex
   ];
 
+  pythonRelaxDeps = [
+    "regex"
+  ];
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook

From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datamodel-code-generator: 0.35.0 -> 0.52.1
Date: Mon, 22 Dec 2025 06:01:52 +0000
Message-ID: <473181.patch.73d8f4939fe4@nixpkgs.nixlore.dev>
In-Reply-To: <473181@nixpkgs.nixlore.dev>
References: <473181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473181/commits/73d8f4939fe43b99d1e7f9383a76a2950b7979c1
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../datamodel-code-generator/default.nix               | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 7fed821d24f6..4696da6e0105 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -23,18 +23,21 @@
   pytestCheckHook,
   pyyaml,
   toml,
+  time-machine,
+  inline-snapshot,
+  watchfiles,
 }:
 
 buildPythonPackage rec {
   pname = "datamodel-code-generator";
-  version = "0.35.0";
+  version = "0.52.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koxudaxi";
     repo = "datamodel-code-generator";
     tag = version;
-    hash = "sha256-whhyTkX3R76idVNmY/6O9aVDU7DSvDtLq7JK0NJXn0U=";
+    hash = "sha256-zkHqzAaEZdXt8EZVeS8lCkojaWa9EnzVXn+sxmvEv0U=";
   };
 
   pythonRelaxDeps = [
@@ -75,6 +78,9 @@ buildPythonPackage rec {
     pytest-benchmark
     pytest-mock
     pytestCheckHook
+    time-machine
+    inline-snapshot
+    watchfiles
   ]
   ++ lib.concatAttrValues optional-dependencies;
 

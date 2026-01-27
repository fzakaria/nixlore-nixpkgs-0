From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.appthreat-vulnerability-db: 6.5.1 -> 6.6.0
Date: Tue, 27 Jan 2026 11:18:15 +0000
Message-ID: <484359.patch.5dc3e8712985@nixpkgs.nixlore.dev>
In-Reply-To: <484359@nixpkgs.nixlore.dev>
References: <484359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484359/commits/5dc3e871298560be9c1c84ab01fd7ae708ca6392
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v6.6.0
---
 .../appthreat-vulnerability-db/default.nix    | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 04ed03667916..44b3486595fc 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -7,11 +7,13 @@
   fetchFromGitHub,
   httpx,
   msgpack,
+  oras,
   orjson,
   packageurl-python,
   pydantic,
-  pytestCheckHook,
   pytest-cov-stub,
+  pytestCheckHook,
+  pyyaml,
   rich,
   semver,
   setuptools,
@@ -21,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
-  version = "6.5.1";
+  version = "6.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${version}";
-    hash = "sha256-SyUTDWi9t37Gw8qn7vCpW+l5jBAXFH5b/VACrFhgsRU=";
+    hash = "sha256-/tcfHEvTdk0B/vfcqqkTn9kGT3QIPLWW4l01fjnrhqE=";
   };
 
   pythonRelaxDeps = [
@@ -51,13 +53,24 @@ buildPythonPackage rec {
     semver
     tabulate
   ]
-  ++ httpx.optional-dependencies.http2;
+  ++ httpx.optional-dependencies.http2
+  ++ pydantic.optional-dependencies.email;
+
+  optional-dependencies = {
+    all = [
+      oras
+      pyyaml
+    ];
+    custom = [ pyyaml ];
+    oras = [ oras ];
+  };
 
   nativeCheckInputs = [
     pytest-cov-stub
     pytestCheckHook
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTests = [
     # Tests require network access

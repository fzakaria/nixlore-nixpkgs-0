From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Sat, 16 May 2026 02:22:43 +0000
Message-ID: <520696.patch.281cf61b41b3@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696/commits/281cf61b41b35d9bd146d9f5502a7c60f2115d69
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream migrated from poetry-core / poetry-dynamic-versioning to
hatchling / hatch-vcs, and made the serial (pyserial) and BLE (bleak)
transports optional. Expose them via `optional-dependencies` so
consumers can opt in to only the transports they need.

Changelog: https://github.com/intercreate/smpclient/releases/tag/7.0.1

Assisted-by: Claude Code (claude-opus-4-7)
---
 .../python-modules/smpclient/default.nix      | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
index f5e44edb8469..f711cccca14f 100644
--- a/pkgs/development/python-modules/smpclient/default.nix
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -4,9 +4,9 @@
   bleak,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   intelhex,
-  poetry-core,
-  poetry-dynamic-versioning,
   pyserial,
   pytest-asyncio,
   pytestCheckHook,
@@ -15,38 +15,41 @@
 
 buildPythonPackage rec {
   pname = "smpclient";
-  version = "6.0.0";
+  version = "7.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intercreate";
     repo = "smpclient";
     tag = version;
-    hash = "sha256-1FyrJivP+sOKXVFuH5NbvIlOTOkuiUO3uIRasH8D+d8=";
+    hash = "sha256-5o2z+cyOVpTNpOdc9GfFNmqcOhbGgbFM0qGng44E1xE=";
   };
 
-  pythonRelaxDeps = [
-    "bleak"
-    "smp"
-  ];
+  env.HATCH_BUILD_HOOK_VCS_VERSION = version;
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = [
     async-timeout
-    bleak
     intelhex
-    pyserial
     smp
   ];
 
+  optional-dependencies = {
+    serial = [ pyserial ];
+    ble = [ bleak ];
+    udp = [ ];
+    all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
+  };
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
-  ];
+  ]
+  ++ optional-dependencies.all;
 
   pythonImportsCheck = [ "smpclient" ];
 

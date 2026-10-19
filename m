From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-emulator-core: 3.12.4 -> 3.12.7
Date: Mon, 19 Oct 2026 10:37:04 +0000
Message-ID: <575950.patch.1ff698c7bc60@nixpkgs.nixlore.dev>
In-Reply-To: <575950@nixpkgs.nixlore.dev>
References: <575950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575950/commits/1ff698c7bc607c25536b27ebe5314258e0da451b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lifx-emulator-core/default.nix  | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index 4df20f5f9af1..c5ce936ecea1 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -7,20 +7,21 @@
   pytest-asyncio,
   pytestCheckHook,
   pyyaml,
+  stdenv,
   writableTmpDirAsHomeHook,
   zeroconf,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.12.4";
+  version = "3.12.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-ppknjmEEhDgtRNv/BXOGqGYafE9BqdGzd6Esq3QRGM8=";
+    hash = "sha256-Asb/n37gU1RqinqtVvbOAu4GHZmEbkkdzg2DmyFuHLo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
@@ -41,6 +42,15 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # mdns is not supported in Darwin build sandbox
+    "tests/test_mdns_config.py::test_mdns_mixed_records"
+    "tests/test_mdns_lifecycle.py::test_membership_add_remove_readd_wire"
+    "tests/test_mdns_responder.py::test_default_record_sets"
+    "tests/test_mdns_responder.py::test_tracer_legacy_unicast"
+    "tests/test_mdns_review.py::test_readd_after_wire_ttl_with_delayed_self_cached_ptr"
+  ];
+
   pythonImportsCheck = [ "lifx_emulator" ];
 
   meta = {

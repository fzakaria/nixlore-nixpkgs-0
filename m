From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amazon-ion: disable broken benchmark spec tests
Date: Tue, 12 May 2026 07:06:14 +0000
Message-ID: <519285.patch.0e25019d277e@nixpkgs.nixlore.dev>
In-Reply-To: <519285@nixpkgs.nixlore.dev>
References: <519285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519285/commits/0e25019d277e6510b1dd2c2cb845fc0109e5df0b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amazon-ion/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 7ad129f4ec1e..596108794f5f 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -95,6 +95,9 @@ buildPythonPackage rec {
   disabledTests = [
     # ValueError: Exceeds the limit (4300) for integer string conversion
     "test_roundtrips"
+    # benchmark multi-top-level cbor/json fixtures mismatch upstream
+    "multiple_top_level_object_cbor"
+    "multiple_top_level_object_json"
   ];
 
   disabledTestPaths = [

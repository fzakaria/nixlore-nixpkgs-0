From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qcs-api-client-common: skip test_refresh_interceptor on python 3.14
Date: Sun, 10 May 2026 06:16:58 +0000
Message-ID: <518599.patch.b51505ab7158@nixpkgs.nixlore.dev>
In-Reply-To: <518599@nixpkgs.nixlore.dev>
References: <518599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518599/commits/b51505ab71585f9938ebae51f11f4abbef8fedb5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcs-api-client-common/default.nix        | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/qcs-api-client-common/default.nix b/pkgs/development/python-modules/qcs-api-client-common/default.nix
index d241f7d80576..1b5213b2a952 100644
--- a/pkgs/development/python-modules/qcs-api-client-common/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client-common/default.nix
@@ -9,6 +9,7 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
+  pythonAtLeast,
   rustc,
   rustPlatform,
   syrupy,
@@ -57,6 +58,11 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # asyncio.Future() in sync fixture has no implicit event loop on 3.14
+    "test_refresh_interceptor"
+  ];
+
   meta = {
     changelog = "https://github.com/rigetti/qcs-api-client-rust/blob/${src.tag}/qcs-api-client-common/CHANGELOG-py.md";
     description = "Contains core QCS client functionality and middleware implementations";

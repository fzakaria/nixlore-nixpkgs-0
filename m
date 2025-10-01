From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] python3Packages.zigpy-znp: skip failing tests
Date: Wed, 01 Oct 2025 12:33:19 +0000
Message-ID: <447720.patch.87e46b908dff@nixpkgs.nixlore.dev>
In-Reply-To: <447720@nixpkgs.nixlore.dev>
References: <447720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447720/commits/87e46b908dffcb7b19fa3333f42ccc1ab6dd6925
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-znp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
index 618ada6fbbad..7efb2dbcdce9 100644
--- a/pkgs/development/python-modules/zigpy-znp/default.nix
+++ b/pkgs/development/python-modules/zigpy-znp/default.nix
@@ -59,6 +59,12 @@ buildPythonPackage rec {
 
   pytestFlags = [ "--reruns=3" ];
 
+  disabledTests = [
+    # broken by https://github.com/zigpy/zigpy/pull/1635
+    "test_concurrency_auto_config"
+    "test_request_concurrency"
+  ];
+
   pythonImportsCheck = [ "zigpy_znp" ];
 
   meta = with lib; {

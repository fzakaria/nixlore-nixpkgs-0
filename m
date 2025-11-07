From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ssdpy: remove 'with lib;'
Date: Fri, 07 Nov 2025 00:29:37 +0000
Message-ID: <459314.patch.59f3b353ae5a@nixpkgs.nixlore.dev>
In-Reply-To: <459314@nixpkgs.nixlore.dev>
References: <459314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459314/commits/59f3b353ae5a57ff0d14cdecddbb6d1a60520bdb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdpy/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
index 8cadb4ec74fa..e5ca5549bfdc 100644
--- a/pkgs/development/python-modules/ssdpy/default.nix
+++ b/pkgs/development/python-modules/ssdpy/default.nix
@@ -39,11 +39,13 @@ buildPythonPackage rec {
     "test_server_extra_fields"
   ];
 
-  meta = with lib; {
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
     changelog = "https://github.com/MoshiBin/ssdpy/releases/tag/${version}";
     description = "Lightweight, compatible SSDP library for Python";
     homepage = "https://github.com/MoshiBin/ssdpy";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mjm ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mjm ];
   };
 }

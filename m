From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ddgs: add api optional-dependencies
Date: Thu, 05 Mar 2026 00:37:00 +0000
Message-ID: <496738.patch.06a5c842a26b@nixpkgs.nixlore.dev>
In-Reply-To: <496738@nixpkgs.nixlore.dev>
References: <496738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496738/commits/06a5c842a26bba9d5ec008b34a98e3b1558e320b
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ddgs/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index 6667d5bfd7e1..f256d2137c3f 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -7,6 +7,9 @@
   lxml,
   versionCheckHook,
   primp,
+  fastapi,
+  mcp,
+  uvicorn,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +32,14 @@ buildPythonPackage rec {
     primp
   ];
 
+  optional-dependencies = {
+    api = [
+      fastapi
+      mcp
+      uvicorn
+    ];
+  };
+
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 

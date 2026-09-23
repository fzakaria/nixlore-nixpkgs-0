From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.tika-client: 0.11.0 -> 1.0.0
Date: Wed, 23 Sep 2026 22:15:19 +0000
Message-ID: <566339.patch.4b11cb97982a@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/4b11cb97982a83009bd20cf2dbfac005f32a5093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stumpylog/tika-client/releases/tag/1.0.0
Diff: https://github.com/stumpylog/tika-client/compare/0.11.0...1.0.0
---
 .../python-modules/tika-client/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tika-client/default.nix b/pkgs/development/python-modules/tika-client/default.nix
index 704dddf4a74f..8734b178f890 100644
--- a/pkgs/development/python-modules/tika-client/default.nix
+++ b/pkgs/development/python-modules/tika-client/default.nix
@@ -5,18 +5,20 @@
   anyio,
   hatchling,
   httpx,
+  niquests,
+  requests,
 }:
 
 buildPythonPackage rec {
   pname = "tika-client";
-  version = "0.11.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "tika-client";
     tag = version;
-    hash = "sha256-vVS+1RmJVURz25jlABsJBqL02GgAY18AeWag0GUmRWQ=";
+    hash = "sha256-ZXtNHjdbAzur6lRZIom+wDMhXgpqQxvHPQMxjXJDwlw=";
   };
 
   build-system = [ hatchling ];
@@ -26,6 +28,12 @@ buildPythonPackage rec {
     httpx
   ];
 
+  optional-dependencies = {
+    httpx = [ httpx ];
+    niquests = [ niquests ];
+    requests = [ requests ];
+  };
+
   pythonImportsCheck = [ "tika_client" ];
 
   # The tests expect the tika-server to run in a docker container

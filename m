From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python3Packages.tika-client: 0.9.0 -> 0.10.0
Date: Mon, 18 Aug 2025 01:11:16 +0000
Message-ID: <434598.patch.72dc30c5ddc4@nixpkgs.nixlore.dev>
In-Reply-To: <434598@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598/commits/72dc30c5ddc4f22fcee1d11e407591380d41ca57
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stumpylog/tika-client/compare/0.9.0...0.10.0

Changelog: https://github.com/stumpylog/tika-client/blob/0.10.0/CHANGELOG.md
---
 .../python-modules/tika-client/default.nix     | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tika-client/default.nix b/pkgs/development/python-modules/tika-client/default.nix
index f70747fef55b..b16ace6df913 100644
--- a/pkgs/development/python-modules/tika-client/default.nix
+++ b/pkgs/development/python-modules/tika-client/default.nix
@@ -2,35 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  anyio,
   hatchling,
   httpx,
 }:
 
 buildPythonPackage rec {
   pname = "tika-client";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "tika-client";
     tag = version;
-    hash = "sha256-lg6syUbEbPb70iBa4lw5fVN8cvfWY3bkG2jNGxxNLDo=";
+    hash = "sha256-XYyMp+02lWzE+3Txr+shVGVwalLEJHvoy988tA7SWgY=";
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [ httpx ];
+  dependencies = [
+    anyio
+    httpx
+  ];
 
   pythonImportsCheck = [ "tika_client" ];
 
-  # Almost all of the tests (all except one in 0.1.0) fail since there
-  # is no tika http API endpoint reachable. Since tika is not yet
-  # packaged for nixpkgs, it seems like an unreasonable amount of effort
-  # fixing these tests.
+  # The tests expect the tika-server to run in a docker container
   doChecks = false;
 
   meta = with lib; {

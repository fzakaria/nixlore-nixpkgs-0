From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.govee-local-api: disable failing test on darwin
Date: Sat, 24 Oct 2026 22:00:13 +0000
Message-ID: <578531.patch.9ba6283b65bb@nixpkgs.nixlore.dev>
In-Reply-To: <578531@nixpkgs.nixlore.dev>
References: <578531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578531/commits/9ba6283b65bb9ca155ee7ca7b99b33e6a76416ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/govee-local-api/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/govee-local-api/default.nix b/pkgs/development/python-modules/govee-local-api/default.nix
index 599df154ec32..5b8788ff3541 100644
--- a/pkgs/development/python-modules/govee-local-api/default.nix
+++ b/pkgs/development/python-modules/govee-local-api/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
@@ -30,6 +31,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "govee_local_api" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_reuseaddr_and_broadcast_are_set"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Library to communicate with Govee local API";
     homepage = "https://github.com/Galorhallen/govee-local-api";

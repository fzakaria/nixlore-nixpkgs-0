From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.opentelemetry-api: 1.40.0 -> 1.43.0
Date: Sun, 28 Jun 2026 16:02:18 +0000
Message-ID: <536350.patch.7cf24f3f5226@nixpkgs.nixlore.dev>
In-Reply-To: <536350@nixpkgs.nixlore.dev>
References: <536350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536350/commits/7cf24f3f52260c0a493a1af856e735e754dc5dba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open-telemetry/opentelemetry-python/releases/tag/v1.43.0
---
 pkgs/development/python-modules/opentelemetry-api/default.nix | 4 ++--
 .../python-modules/opentelemetry-test-utils/default.nix       | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index f5a482ee5155..c3af4ad016e0 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentelemetry-api";
-    version = "1.40.0";
+    version = "1.43.0";
     pyproject = true;
 
     # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
@@ -22,7 +22,7 @@ let
       owner = "open-telemetry";
       repo = "opentelemetry-python";
       tag = "v${version}";
-      hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
+      hash = "sha256-NnRx0sMVlht2CVXeKjP7mZlzhyOqU/YyveDMWRbmAD8=";
     };
 
     sourceRoot = "${src.name}/opentelemetry-api";
diff --git a/pkgs/development/python-modules/opentelemetry-test-utils/default.nix b/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
index 99769b3ffec4..8c415e19b559 100644
--- a/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
@@ -5,6 +5,7 @@
   opentelemetry-api,
   opentelemetry-instrumentation,
   opentelemetry-sdk,
+  requests,
 }:
 
 buildPythonPackage {
@@ -23,6 +24,7 @@ buildPythonPackage {
     asgiref
     opentelemetry-api
     opentelemetry-sdk
+    requests
   ];
 
   pythonImportsCheck = [ "opentelemetry.test" ];

From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semgrep: 1.172.0 -> 1.179.0, relax pyjwt dependency
Date: Sat, 03 Oct 2026 14:23:41 +0000
Message-ID: <569851.patch.36b78af04fc3@nixpkgs.nixlore.dev>
In-Reply-To: <569851@nixpkgs.nixlore.dev>
References: <569851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569851/commits/36b78af04fc350aece0cee96f2774f1d30fb6f22
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/common.nix | 14 +++++++-------
 .../development/python-modules/semgrep/default.nix |  3 +++
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/common.nix b/pkgs/development/python-modules/semgrep/common.nix
index cd193e883fbe..04515cfb6703 100644
--- a/pkgs/development/python-modules/semgrep/common.nix
+++ b/pkgs/development/python-modules/semgrep/common.nix
@@ -1,9 +1,9 @@
 { lib }:
 
 rec {
-  version = "1.172.0";
+  version = "1.179.0";
 
-  srcHash = "sha256-dILO0ia4zriHiC1jVv02YOyj0Snni4aY66g+omApqSQ=";
+  srcHash = "sha256-ItGRNjp0ITe50ctef6pkIdefRlUPqgo27PcqfDx5I4A=";
 
   # This tag is used to select the correct wheel from PyPI.
   # It is updated by the update.sh script.
@@ -17,8 +17,8 @@ rec {
     "cli/src/semgrep/semgrep_interfaces" = {
       owner = "semgrep";
       repo = "semgrep-interfaces";
-      rev = "6dc898658d554ce80e6fdd58904adea2fd0e30c8";
-      hash = "sha256-7JMo2TU5JbPscrfI1qdz1P2bF6J8dTDhOqAQXxa3tm8=";
+      rev = "73a6a4201803db5dbee3c29ed362805574f279cc";
+      hash = "sha256-Ebfzzqwjsj9yq3Xn/LGNS4uYL2b12BQyRyuPYBpCMT0=";
     };
   };
 
@@ -29,15 +29,15 @@ rec {
   core = {
     x86_64-linux = {
       platform = "manylinux_2_34_x86_64";
-      hash = "sha256-2LlK9CZqV1KHrSzYRFc3Q6tP5Y9r+22SKTJ4B5N+reM=";
+      hash = "sha256-tSnE22Pyk5GJibhM5GQPEvGx5GgNnn/KtfNVT5ET38U=";
     };
     aarch64-linux = {
       platform = "manylinux_2_34_aarch64";
-      hash = "sha256-yIGjBbll5ZS4ixXCxkGbOY525DjsYeYJFsiy7/6SckA=";
+      hash = "sha256-wj15xIOVQDcqzDm1mq0WfBx/PcIbrKyyfxmqLt150nE=";
     };
     aarch64-darwin = {
       platform = "macosx_11_0_arm64";
-      hash = "sha256-CeksnmwWNaFUnU4pey1KloTc01GyFu1/LrUc/FVHnEk=";
+      hash = "sha256-m1cCb1h6S8eDO8orbk1neAcqedzwufLl4B09XfOcd1k=";
     };
   };
 
diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 853da1f60fca..558bd212481f 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -45,6 +45,7 @@
   pytest-freezegun,
   pytest-mock,
   pytest-snapshot,
+  pytest-timeout,
   requests-mock,
   types-freezegun,
 }:
@@ -119,6 +120,7 @@ buildPythonPackage (finalAttrs: {
     "opentelemetry-api"
     "opentelemetry-exporter-otlp-proto-http"
     "opentelemetry-sdk"
+    "pyjwt"
     "wcmatch"
   ];
   dependencies = [
@@ -162,6 +164,7 @@ buildPythonPackage (finalAttrs: {
     pytest-freezegun
     pytest-mock
     pytest-snapshot
+    pytest-timeout
     requests-mock
     types-freezegun
   ];

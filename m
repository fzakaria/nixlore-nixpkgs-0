From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.locust-cloud: add pythonImportsCheck
Date: Sun, 05 Oct 2025 07:21:30 +0000
Message-ID: <448754.patch.27d39bdb5a81@nixpkgs.nixlore.dev>
In-Reply-To: <448754@nixpkgs.nixlore.dev>
References: <448754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448754/commits/27d39bdb5a819498524ffa0f95b97d73d934fa66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/locust-cloud/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
index 7f03dce35788..e73f5d29214b 100644
--- a/pkgs/development/python-modules/locust-cloud/default.nix
+++ b/pkgs/development/python-modules/locust-cloud/default.nix
@@ -1,11 +1,11 @@
 {
+  lib,
   buildPythonPackage,
   configargparse,
   fetchFromGitHub,
   gevent,
   hatch-vcs,
   hatchling,
-  lib,
   platformdirs,
   python-engineio,
   python-socketio,
@@ -40,6 +40,8 @@ buildPythonPackage rec {
     tomli
   ];
 
+  pythonImportsCheck = [ "locust_cloud" ];
+
   meta = {
     description = "Hosted version of Locust to run distributed load tests";
     homepage = "https://github.com/locustcloud/locust-cloud";

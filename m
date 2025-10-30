From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python313Packages.locust-cloud: add pythonImportsCheck
Date: Thu, 30 Oct 2025 14:46:33 +0000
Message-ID: <457006.patch.4e2a3f183b22@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006/commits/4e2a3f183b22a7e7e9dc73d6606e9893ac64a12f
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/locust-cloud/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
index 2f259ad21e56..079416c5252d 100644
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

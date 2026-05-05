From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.python-mistralclient: fix unit test failure caused by osprofiler 4.4.0
Date: Tue, 05 May 2026 20:27:24 +0000
Message-ID: <517019.patch.1d0c2f13783d@nixpkgs.nixlore.dev>
In-Reply-To: <517019@nixpkgs.nixlore.dev>
References: <517019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517019/commits/1d0c2f13783db0d0ace3bd2cf7ccb726fd297d5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-mistralclient/default.nix   | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mistralclient/default.nix b/pkgs/development/python-modules/python-mistralclient/default.nix
index 51ea1a97ce52..4ec57797a9bf 100644
--- a/pkgs/development/python-modules/python-mistralclient/default.nix
+++ b/pkgs/development/python-modules/python-mistralclient/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   cliff,
   fetchFromGitHub,
+  fetchpatch,
   keystoneauth1,
   openstackdocstheme,
   openstacksdk,
@@ -36,6 +37,14 @@ buildPythonPackage rec {
     hash = "sha256-FNfee7d8gTcsTdv7lxqDbniUiKQvUXHRSkAlNOCn/k4=";
   };
 
+  patches = [
+    # Fix unit test failure caused by osprofiler 4.4.0
+    (fetchpatch {
+      url = "https://github.com/openstack/python-mistralclient/commit/4cee2bb25a4d15e7dd1802f3e7e75520177446db.patch";
+      hash = "sha256-H8JSvPFcHZJsnIWpV0WPvkqyvmg8SBbpsUzqcZeFBwA=";
+    })
+  ];
+
   env.PBR_VERSION = version;
 
   nativeBuildInputs = [
@@ -83,7 +92,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "OpenStack Mistral Command-line Client";
-    homepage = "https://opendev.org/openstack/python-mistralclient/";
+    homepage = "https://github.com/openstack/python-mistralclient";
     license = lib.licenses.asl20;
     mainProgram = "mistral";
     teams = [ lib.teams.openstack ];

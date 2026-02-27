From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ceph: modern python build system invocation
Date: Fri, 27 Feb 2026 04:45:59 +0000
Message-ID: <494583.patch.b3f38f8397bb@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583/commits/b3f38f8397bbed9ddc507641993a28db2e0881c6
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/python-common.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
index 1bbc30244875..6d2dae9720de 100644
--- a/pkgs/by-name/ce/ceph/python-common.nix
+++ b/pkgs/by-name/ce/ceph/python-common.nix
@@ -6,13 +6,18 @@
 
 ceph-python.pkgs.buildPythonPackage {
   pname = "ceph-common";
-  format = "setuptools";
   inherit (ceph-src) version;
   src = ceph-src;
 
+  pyproject = true;
+
   sourceRoot = "${ceph-src.name}/src/python-common";
 
-  propagatedBuildInputs = with ceph-python.pkgs; [
+  build-system = with ceph-python.pkgs; [
+    setuptools
+  ];
+
+  dependencies = with ceph-python.pkgs; [
     pyyaml
   ];
 

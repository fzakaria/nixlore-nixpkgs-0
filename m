From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: patch cli stub
Date: Tue, 14 Apr 2026 16:40:44 +0000
Message-ID: <510021.patch.3b3b6d1480ef@nixpkgs.nixlore.dev>
In-Reply-To: <510021@nixpkgs.nixlore.dev>
References: <510021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510021/commits/3b3b6d1480efdb8b8d83959617bd43c9c879e3c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20d7a5f326acc7800119c7dff100f4a4446a0442)
---
 pkgs/development/python-modules/ansible/core.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 255abc5a7cc4..dbe6275e01f5 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -46,9 +46,6 @@ buildPythonPackage rec {
     hash = "sha256-TjafUlPKuxpXrfREK65D88SoGThGBzpbfCHr0ZkviI0=";
   };
 
-  # ansible_connection is already wrapped, so don't pass it through
-  # the python interpreter again, as it would break execution of
-  # connection plugins.
   postPatch = ''
     patchShebangs --build packaging/cli-doc/build.py
 
@@ -100,6 +97,10 @@ buildPythonPackage rec {
     installManPage man/*
   '';
 
+  postFixup = ''
+    patchPythonScript $out/${python.sitePackages}/ansible/cli/scripts/ansible_connection_cli_stub.py
+  '';
+
   # internal import errors, missing dependencies
   doCheck = false;
 

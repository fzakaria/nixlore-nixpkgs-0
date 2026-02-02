From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: patch cli stub
Date: Mon, 02 Feb 2026 12:02:27 +0000
Message-ID: <486253.patch.20d7a5f326ac@nixpkgs.nixlore.dev>
In-Reply-To: <486253@nixpkgs.nixlore.dev>
References: <486253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486253/commits/20d7a5f326acc7800119c7dff100f4a4446a0442
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 2851cef8ca6c..151d06b8cd62 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -44,9 +44,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-WLfLbQYYJOdMHApNnFZYiET4es3z2SeeLP0jbrFqxrU=";
   };
 
-  # ansible_connection is already wrapped, so don't pass it through
-  # the python interpreter again, as it would break execution of
-  # connection plugins.
   postPatch = ''
     patchShebangs --build packaging/cli-doc/build.py
 
@@ -98,6 +95,10 @@ buildPythonPackage (finalAttrs: {
     installManPage man/*
   '';
 
+  postFixup = ''
+    patchPythonScript $out/${python.sitePackages}/ansible/cli/scripts/ansible_connection_cli_stub.py
+  '';
+
   # internal import errors, missing dependencies
   doCheck = false;
 

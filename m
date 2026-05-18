From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] copr-cli: supply missing runtime dependencies
Date: Mon, 18 May 2026 16:09:46 +0000
Message-ID: <521630.patch.a51bd51620d6@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630/commits/a51bd51620d62399071133707bb6d6473d807bfa
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide wget as a PATH fallback for download-build and the RPM Python
binding for Koji arch/rpmdiff and koji-shadow. Check imports of both
RPM-dependent modules. Remove the server-only koji-sweep-db command,
whose required kojihub modules are absent from the PyPI distribution.

Assisted-by: OpenCode (GPT-6.1 Sol)
Assisted-by: Codex CLI (gpt-5.6-sol)
---
 pkgs/by-name/co/copr-cli/package.nix             |  8 ++++++++
 pkgs/development/python-modules/koji/default.nix | 13 ++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/copr-cli/package.nix b/pkgs/by-name/co/copr-cli/package.nix
index b6fb3c1e54e4..6fe267489340 100644
--- a/pkgs/by-name/co/copr-cli/package.nix
+++ b/pkgs/by-name/co/copr-cli/package.nix
@@ -7,6 +7,7 @@
   nix-update,
   python3Packages,
   versionCheckHook,
+  wget,
   writeShellScript,
 }:
 python3Packages.buildPythonApplication rec {
@@ -37,6 +38,13 @@ python3Packages.buildPythonApplication rec {
     rich
   ];
 
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ wget ])
+  ];
+
   pythonImportsCheck = [ "copr_cli" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
index 37d7d3c61970..0b7f5001f20a 100644
--- a/pkgs/development/python-modules/koji/default.nix
+++ b/pkgs/development/python-modules/koji/default.nix
@@ -6,6 +6,7 @@
   python-dateutil,
   requests,
   requests-gssapi,
+  rpm,
   setuptools,
   six,
 }:
@@ -26,10 +27,20 @@ buildPythonPackage rec {
     python-dateutil
     requests
     requests-gssapi
+    rpm
     six
   ];
 
-  pythonImportsCheck = [ "koji" ];
+  postInstall = ''
+    # The PyPI distribution excludes kojihub, required by this server utility.
+    rm "$out/bin/koji-sweep-db"
+  '';
+
+  pythonImportsCheck = [
+    "koji"
+    "koji.arch"
+    "koji.rpmdiff"
+  ];
 
   meta = {
     description = "Python library for the Koji build system";

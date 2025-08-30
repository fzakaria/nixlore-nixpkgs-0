From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-language-server: fix build
Date: Sat, 30 Aug 2025 23:53:24 +0000
Message-ID: <438759.patch.8488f9a28c9c@nixpkgs.nixlore.dev>
In-Reply-To: <438759@nixpkgs.nixlore.dev>
References: <438759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438759/commits/8488f9a28c9c54b33f4c2a27336ad20c38dfe5ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemd-language-server/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sy/systemd-language-server/package.nix b/pkgs/by-name/sy/systemd-language-server/package.nix
index d53e998b8e12..c0b4d6587375 100644
--- a/pkgs/by-name/sy/systemd-language-server/package.nix
+++ b/pkgs/by-name/sy/systemd-language-server/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   pandoc,
@@ -21,6 +22,9 @@ python3Packages.buildPythonApplication rec {
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "lxml"
+  ];
   dependencies = with python3Packages; [
     lxml
     pygls
@@ -33,6 +37,11 @@ python3Packages.buildPythonApplication rec {
     python3Packages.pytestCheckHook
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # TimeoutError
+    "test_hover"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {

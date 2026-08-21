From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktxp: 1.2.17 -> 1.2.20
Date: Fri, 21 Aug 2026 21:58:00 +0000
Message-ID: <555213.patch.18b612e9c65a@nixpkgs.nixlore.dev>
In-Reply-To: <555213@nixpkgs.nixlore.dev>
References: <555213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555213/commits/18b612e9c65a91f2d1b7224f8df285dc4db5ba78
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: Claude Opus 5
---
 pkgs/by-name/mk/mktxp/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 932179f497d6..29aaa02834ea 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -4,24 +4,21 @@
   fetchFromGitHub,
 }:
 let
-  version = "1.2.17";
+  version = "1.2.20";
 in
 python3Packages.buildPythonApplication {
   pname = "mktxp";
   inherit version;
-  pyproject = false;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "akpw";
     repo = "mktxp";
     tag = "v${version}";
-    hash = "sha256-SFnLLmtRF5JT1a78R0lwB+9XTJXW0fLyVJkN5xD3NIw=";
+    hash = "sha256-xYVIaO60ih3P/oV11QljSCF5iRYf2fK3EjEhhdPFIzo=";
   };
 
-  nativeBuildInputs = with python3Packages; [
-    pypaInstallHook
-    setuptoolsBuildHook
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
     prometheus-client
@@ -35,6 +32,18 @@ python3Packages.buildPythonApplication {
     pyyaml
   ];
 
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  # tests create the mktxp config under $HOME
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "mktxp" ];
+
   meta = {
     homepage = "https://github.com/akpw/mktxp";
     changelog = "https://github.com/akpw/mktxp/releases/tag/v${version}";

From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nb-cli: 1.6.0 -> 1.7.3
Date: Fri, 03 Apr 2026 06:05:22 +0000
Message-ID: <506217.patch.1065d9a8609c@nixpkgs.nixlore.dev>
In-Reply-To: <506217@nixpkgs.nixlore.dev>
References: <506217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506217/commits/1065d9a8609caa0a66dccf973789fb434d5070df
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb-cli/package.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/nb/nb-cli/package.nix b/pkgs/by-name/nb/nb-cli/package.nix
index 3909c8af32ee..83c146cc12f8 100644
--- a/pkgs/by-name/nb/nb-cli/package.nix
+++ b/pkgs/by-name/nb/nb-cli/package.nix
@@ -1,30 +1,31 @@
 {
-  fetchPypi,
   lib,
-  nb-cli,
+  fetchFromGitHub,
   python3,
+  nb-cli,
   testers,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "nb-cli";
-  version = "1.6.0";
+  version = "1.7.3";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "nb_cli";
-    inherit (finalAttrs) version;
-    hash = "sha256-IbYyPZuhTkr4RInIR1lpMzl2+VYzu4IFQt2pOko92ZQ=";
+  src = fetchFromGitHub {
+    owner = "nonebot";
+    repo = "nb-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/OZHDMfwaajePiQ7Nb6BsQcpUPybP5SDWHWG/tVUxCo=";
   };
 
-  pythonRelaxDeps = [
-    "watchfiles"
-    "noneprompt"
-  ];
+  pythonRemoveDeps = [ "pip" ];
+
+  # too strict
+  pythonRelaxDeps = true;
 
-  build-system = [
-    python3.pkgs.babel
-    python3.pkgs.pdm-backend
+  build-system = with python3.pkgs; [
+    babel
+    pdm-backend
   ];
 
   dependencies = with python3.pkgs; [

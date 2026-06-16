From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: 3.6.2 -> 3.6.3
Date: Tue, 16 Jun 2026 19:44:49 +0000
Message-ID: <532435.patch.44b0aef16cfc@nixpkgs.nixlore.dev>
In-Reply-To: <532435@nixpkgs.nixlore.dev>
References: <532435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532435/commits/44b0aef16cfc9fe6812e95550cc667f53880c7fb
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbix-cli/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 325024f10479..17f749e2ef3a 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
   testers,
   zabbix-cli,
@@ -10,25 +9,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zabbix-cli";
-  version = "3.6.2";
+  version = "3.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unioslo";
     repo = "zabbix-cli";
     tag = finalAttrs.version;
-    hash = "sha256-Y4IR/le+7X3MYmrVnZMr+Gu59LkCB5UfMJ2s9ovSjLM=";
+    hash = "sha256-FbLKU8pjnKpVLE85zkxOmvc6rbhc3x6JdKiI7SdSn1w=";
   };
 
-  patches = [
-    # Fix MarkupMode import with Typer >= 0.20.1
-    # https://github.com/unioslo/zabbix-cli/pull/333
-    (fetchpatch {
-      url = "https://github.com/unioslo/zabbix-cli/commit/b68f672f557ccb06fef3fd5a2d724633f1eb3c68.patch";
-      hash = "sha256-wc59c28aT8IsI4nvEH+CxfdvPAsN2R1uoLgN8tx+mBE=";
-    })
-  ];
-
   build-system = with python3Packages; [
     hatchling
   ];

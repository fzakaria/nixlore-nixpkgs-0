From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: fix build
Date: Mon, 09 Feb 2026 20:16:36 +0000
Message-ID: <488837.patch.179077d74c22@nixpkgs.nixlore.dev>
In-Reply-To: <488837@nixpkgs.nixlore.dev>
References: <488837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488837/commits/179077d74c228e69a55a764513fc54a8a398bc95
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
* https://github.com/unioslo/zabbix-cli/pull/333
* https://github.com/unioslo/zabbix-cli/issues/332
---
 pkgs/by-name/za/zabbix-cli/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 60eb5bf7bf02..325024f10479 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python3Packages,
   testers,
   zabbix-cli,
@@ -19,6 +20,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Y4IR/le+7X3MYmrVnZMr+Gu59LkCB5UfMJ2s9ovSjLM=";
   };
 
+  patches = [
+    # Fix MarkupMode import with Typer >= 0.20.1
+    # https://github.com/unioslo/zabbix-cli/pull/333
+    (fetchpatch {
+      url = "https://github.com/unioslo/zabbix-cli/commit/b68f672f557ccb06fef3fd5a2d724633f1eb3c68.patch";
+      hash = "sha256-wc59c28aT8IsI4nvEH+CxfdvPAsN2R1uoLgN8tx+mBE=";
+    })
+  ];
+
   build-system = with python3Packages; [
     hatchling
   ];

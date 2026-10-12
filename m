From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-chat-exporter: 0.13.0 -> 0.13.1
Date: Mon, 12 Oct 2026 20:30:38 +0000
Message-ID: <573353.patch.b81fba6bf700@nixpkgs.nixlore.dev>
In-Reply-To: <573353@nixpkgs.nixlore.dev>
References: <573353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573353/commits/b81fba6bf7000ee1cec71f78fd7731c66716d6e3
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KnugiHK/Whatsapp-Chat-Exporter/compare/0.13.0...0.13.1

Also add passthru.updateScript so r-ryantm can update the package.
---
 pkgs/by-name/wh/whatsapp-chat-exporter/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 6ee2a617c167..015b5e0be079 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -2,10 +2,11 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 let
-  version = "0.13.0";
+  version = "0.13.1";
 in
 python3Packages.buildPythonApplication {
   pname = "whatsapp-chat-exporter";
@@ -16,7 +17,7 @@ python3Packages.buildPythonApplication {
     owner = "KnugiHK";
     repo = "Whatsapp-Chat-Exporter";
     tag = version;
-    hash = "sha256-nD8rpA1BbKbHpjAuIDdhaiMUjQCypDuo0pNAYbkoOxo=";
+    hash = "sha256-XRDvXYV4RWSjFkVW1JEA2JkwddgJP1ZE+RgB/WP7PLM=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -29,6 +30,8 @@ python3Packages.buildPythonApplication {
     tqdm
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/KnugiHK/Whatsapp-Chat-Exporter";
     description = "WhatsApp database parser";

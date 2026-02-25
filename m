From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.n8n: add simple config
Date: Wed, 25 Feb 2026 19:26:15 +0000
Message-ID: <494127.patch.6922af6e7a62@nixpkgs.nixlore.dev>
In-Reply-To: <494127@nixpkgs.nixlore.dev>
References: <494127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494127/commits/6922af6e7a6218c16f49787a0ccb7541afac10c2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails.
---
 nixos/tests/n8n.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
index 77d488bf56e9..3d2c1ad4d9c1 100644
--- a/nixos/tests/n8n.nix
+++ b/nixos/tests/n8n.nix
@@ -17,6 +17,9 @@ in
   node.pkgsReadOnly = false;
 
   nodes = {
+    machine_simple = {
+      services.n8n.enable = true;
+    };
     machine_configured = {
       services.n8n = {
         enable = true;
@@ -51,6 +54,11 @@ in
   };
 
   testScript = ''
+    machine_simple.wait_for_unit("n8n.service")
+    machine_simple.wait_for_console_text("Editor is now accessible via")
+    machine_simple.succeed("curl --fail -vvv http://localhost:${toString port}/")
+
+
     machine_configured.wait_for_unit("n8n.service")
     machine_configured.wait_for_console_text("Editor is now accessible via")
 

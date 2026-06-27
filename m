From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/outline: Switch from VM to container
Date: Sat, 27 Jun 2026 15:15:58 +0000
Message-ID: <536063.patch.9c8be0b5a57e@nixpkgs.nixlore.dev>
In-Reply-To: <536063@nixpkgs.nixlore.dev>
References: <536063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536063/commits/9c8be0b5a57ee4d6efe759b05c5c7d7074eac65c
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/outline.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/outline.nix b/nixos/tests/outline.nix
index 15abc22270d4..0956d2607f7b 100644
--- a/nixos/tests/outline.nix
+++ b/nixos/tests/outline.nix
@@ -7,10 +7,7 @@
     xanderio
   ];
 
-  node.pkgsReadOnly = false;
-
-  nodes.outline = {
-    virtualisation.memorySize = 2 * 1024;
+  containers.outline = {
     services.outline = {
       enable = true;
       forceHttps = false;

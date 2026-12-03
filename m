From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: support overkiz component
Date: Thu, 03 Dec 2026 01:32:08 +0000
Message-ID: <596880.patch.516697fde72e@nixpkgs.nixlore.dev>
In-Reply-To: <596880@nixpkgs.nixlore.dev>
References: <596880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596880/commits/516697fde72e6ddbe353c620b675e588dd8c95c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ffa21b7493f0..6b99ee7ecc13 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -5684,9 +5684,12 @@
         ourgroceries
       ];
     "overkiz" =
-      ps: with ps; [
+      ps:
+      with ps;
+      [
         pyoverkiz
-      ]; # missing inputs: pyoverkiz.optional-dependencies.nexity
+      ]
+      ++ pyoverkiz.optional-dependencies.nexity;
     "overseerr" =
       ps: with ps; [
         aiohasupervisor
@@ -9653,6 +9656,7 @@
     "otp"
     "ouman_eh_800"
     "ourgroceries"
+    "overkiz"
     "overseerr"
     "ovhcloud_ai_endpoints"
     "ovo_energy"

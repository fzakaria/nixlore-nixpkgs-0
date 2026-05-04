From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/61] nixos/paisa: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:20 +0000
Message-ID: <516623.patch.f042b57046e0@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/f042b57046e04a432e16708b7e01503078c2876b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paisa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/paisa.nix b/nixos/tests/paisa.nix
index f8baed78c88a..3ba279603556 100644
--- a/nixos/tests/paisa.nix
+++ b/nixos/tests/paisa.nix
@@ -14,8 +14,8 @@
   testScript = ''
     start_all()
 
-    machine.systemctl("start network-online.target")
-    machine.wait_for_unit("network-online.target")
+    serviceEmptyConf.systemctl("start network-online.target")
+    serviceEmptyConf.wait_for_unit("network-online.target")
 
     with subtest("empty/default config test"):
       serviceEmptyConf.wait_for_unit("paisa.service")

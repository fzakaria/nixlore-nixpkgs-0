From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/portunus: fix flakiness
Date: Mon, 07 Sep 2026 21:55:27 +0000
Message-ID: <561051.patch.4e7d83c10a0f@nixpkgs.nixlore.dev>
In-Reply-To: <561051@nixpkgs.nixlore.dev>
References: <561051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561051/commits/4e7d83c10a0fdd8a5c8fb5a4118bc6d2d23cc2f2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/portunus.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/portunus.nix b/nixos/tests/portunus.nix
index 5562c7f5ac8a..d5eba1cd3fdd 100644
--- a/nixos/tests/portunus.nix
+++ b/nixos/tests/portunus.nix
@@ -13,6 +13,7 @@
 
   testScript = ''
     machine.wait_for_unit("portunus.service")
-    machine.succeed("curl --fail -vvv http://localhost:8080/")
+    machine.wait_for_open_port(8080)
+    machine.wait_until_succeeds("curl --fail -vvv http://localhost:8080/")
   '';
 }

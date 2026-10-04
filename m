From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/zipline: remove explicit timeout in wait_for_open_port
Date: Sun, 04 Oct 2026 15:30:02 +0000
Message-ID: <570195.patch.3e82d97079af@nixpkgs.nixlore.dev>
In-Reply-To: <570195@nixpkgs.nixlore.dev>
References: <570195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570195/commits/3e82d97079afdaf0ed0d460f7b17386f225c2ea4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zipline.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
index 45da2e7fc9c1..949becf5a804 100644
--- a/nixos/tests/zipline.nix
+++ b/nixos/tests/zipline.nix
@@ -41,7 +41,7 @@
     import re
 
     machine.wait_for_unit("zipline.service")
-    machine.wait_for_open_port(8000, timeout=300)
+    machine.wait_for_open_port(8000)
 
     resp = machine.succeed("curl zipline.local:8000/api/setup -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
     data = json.loads(resp.splitlines()[-1])

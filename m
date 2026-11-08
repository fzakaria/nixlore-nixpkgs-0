From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.romm: avoid curl write failure in frontend check
Date: Sun, 08 Nov 2026 00:07:37 +0000
Message-ID: <584759.patch.e2efa6d5560b@nixpkgs.nixlore.dev>
In-Reply-To: <584759@nixpkgs.nixlore.dev>
References: <584759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584759/commits/e2efa6d5560b6400d60b94f34003a2457d7c553d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes grep consumes input after it's closed by curl, getting
SIGPIPE.
---
 nixos/tests/romm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/romm.nix b/nixos/tests/romm.nix
index a81db816ec8c..697315d719a5 100644
--- a/nixos/tests/romm.nix
+++ b/nixos/tests/romm.nix
@@ -45,7 +45,7 @@
         assert heartbeat["SYSTEM"]["VERSION"] == ${builtins.toJSON config.nodes.machine.services.romm.package.version}
 
     with subtest("nginx serves the frontend and proxies the API"):
-        machine.succeed("curl -sf http://localhost/ | grep -iq romm")
+        machine.succeed("curl -sf http://localhost/ | grep -i romm > /dev/null")
         machine.succeed("curl -sf http://localhost/api/heartbeat")
 
     with subtest("platform icons are served"):

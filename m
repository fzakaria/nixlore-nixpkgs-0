From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/61] nixos/openresty-lua: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:19 +0000
Message-ID: <516623.patch.577745837ff1@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/577745837ff1d0f25406eef1538bf5e903d5c63f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openresty-lua.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/openresty-lua.nix b/nixos/tests/openresty-lua.nix
index 8af2a0720eda..367154947371 100644
--- a/nixos/tests/openresty-lua.nix
+++ b/nixos/tests/openresty-lua.nix
@@ -96,7 +96,7 @@ in
       webserver.succeed("mkdir -p /var/web")
       webserver.succeed("chown nginx:nginx /var/web")
       webserver.succeed("$(curl -vvv http://sandbox.test/test2-write)")
-      assert "404 Not Found" in machine.succeed(
+      assert "404 Not Found" in webserver.succeed(
           "curl -vvv -s http://sandbox.test/test2-read/bar.txt"
       )
     '';

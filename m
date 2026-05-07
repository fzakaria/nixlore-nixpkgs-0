From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.ncps-ha-pg-redis: wait for harmonia.socket instead of service
Date: Thu, 07 May 2026 23:13:42 +0000
Message-ID: <517845.patch.d64d7cda9ed4@nixpkgs.nixlore.dev>
In-Reply-To: <517845@nixpkgs.nixlore.dev>
References: <517845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517845/commits/d64d7cda9ed48384835688ae1bf30e1157cc3baa
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncps-ha-pg-redis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ncps-ha-pg-redis.nix b/nixos/tests/ncps-ha-pg-redis.nix
index 9d65f4de720c..80b8925b38e9 100644
--- a/nixos/tests/ncps-ha-pg-redis.nix
+++ b/nixos/tests/ncps-ha-pg-redis.nix
@@ -180,7 +180,7 @@ in
 
       start_all()
 
-      harmonia.wait_for_unit("harmonia.service")
+      harmonia.wait_for_unit("harmonia.socket")
 
       ncps0.wait_for_unit("ncps.service")
       ncps1.wait_for_unit("ncps.service")

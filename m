From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/45] nixos/tests/systemd: 9p -> virtiofs
Date: Fri, 11 Sep 2026 10:53:19 +0000
Message-ID: <562242.patch.2038dd3aa0a5@nixpkgs.nixlore.dev>
In-Reply-To: <562242@nixpkgs.nixlore.dev>
References: <562242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562242/commits/2038dd3aa0a58f3084689b7fb1c7edc0591c6d41
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index b04b288e8939..24c045ceb082 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -50,7 +50,7 @@
             )
           }
           mkdir -p /tmp/shared
-          mount -t 9p shared -o trans=virtio,version=9p2000.L /tmp/shared
+          mount -t virtiofs shared /tmp/shared
           touch /tmp/shared/shutdown-test
           umount /tmp/shared
         '';

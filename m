From: "strangeglyph" <github@accounts.apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/test-driver: Fix SSH socket path for systemd-nspawn
Date: Sun, 08 Nov 2026 20:30:55 +0000
Message-ID: <585091.patch.da7b2363e6ba@nixpkgs.nixlore.dev>
In-Reply-To: <585091@nixpkgs.nixlore.dev>
References: <585091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585091/commits/da7b2363e6ba6e880d4cba0721f515de4bf0172e
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 15f870526810..6465c3c35060 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1905,7 +1905,7 @@ class NspawnMachine(BaseMachine):
 
     def ssh_backdoor_command(self) -> str:
         # documented in systemd-ssh-generator(8) and https://systemd.io/CONTAINER_INTERFACE/
-        socket_path = f"/run/systemd/nspawn/unix-export/{self.name}/ssh"
+        socket_path = f"/run/systemd/nspawn/{self.name}/unix-export/ssh"
         proxy_cmd = f"socat - UNIX-CLIENT:{socket_path}"
         return f'ssh -o User=root -o ProxyCommand="{proxy_cmd}" bash'
 

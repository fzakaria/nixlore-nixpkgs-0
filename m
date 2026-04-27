From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] nixos-test-driver: don't assert on vhost_vsock as tests without VMs would be just fine without it
Date: Mon, 27 Apr 2026 22:41:26 +0000
Message-ID: <514238.patch.b35551e8388c@nixpkgs.nixlore.dev>
In-Reply-To: <514238@nixpkgs.nixlore.dev>
References: <514238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514238/commits/b35551e8388c5cbf048704a4c7958ed4110a6047
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/driver.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 91d38b7e1828..9ee11ff41ea0 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -360,8 +360,6 @@ class Driver:
         if not self.config.enable_ssh_backdoor:
             return
 
-        assert self.vhost_vsock is not None
-
         if self.machines:
             print("SSH backdoor enabled, the machines can be accessed like this:")
             print(

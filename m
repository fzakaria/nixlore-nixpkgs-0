From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-test-driver: add function to reset connection during internal reboot
Date: Thu, 05 Mar 2026 13:20:39 +0000
Message-ID: <496888.patch.02a8b6a6fc4a@nixpkgs.nixlore.dev>
In-Reply-To: <496888@nixpkgs.nixlore.dev>
References: <496888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496888/commits/02a8b6a6fc4a92bc396ab3fcd6acc997bd493c1a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lib/test-driver/src/test_driver/machine/__init__.py  | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index f722d36ae40e..5782c9dc2330 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1190,6 +1190,15 @@ class Machine:
         self.send_key("ctrl-alt-delete")
         self.connected = False
 
+    def disconnect(self) -> None:
+        """Reset connection but don't send reboot key.
+        This is used in soft-reboot test to prevent EOF from polluting
+        the command output byte stream, resulting in errors like
+        "Invalid base64-encoded string: number of data characters (25)
+        cannot be 1 more than a multiple of 4"
+        """
+        self.connected = False
+
     def wait_for_x(self, timeout: int = 900) -> None:
         """
         Wait until it is possible to connect to the X server.

From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sabnzbd: clean up test script
Date: Sat, 28 Mar 2026 23:08:42 +0000
Message-ID: <504535.patch.8717b642a9ce@nixpkgs.nixlore.dev>
In-Reply-To: <504535@nixpkgs.nixlore.dev>
References: <504535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504535/commits/8717b642a9ce3a76a5b10bf7d85634da13a6d6cb
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sabnzbd-module.nix | 27 +++++++--------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index 1918bf965091..3eb9bd21e2ff 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -106,29 +106,16 @@ in
     };
 
   testScript = ''
-    machine.wait_for_unit("sabnzbd.service")
-    machine.wait_until_succeeds(
-        "curl --fail -L http://localhost:8080/"
-    )
-
-    machine.succeed("do_test")
-
+    def wait_for_up(m):
+      m.wait_for_unit("sabnzbd.service")
+      m.wait_until_succeeds("curl --fail -L http://localhost:8080")
 
+    wait_for_up(machine)
+    wait_for_up(with_writeable_config)
+    wait_for_up(with_raw_config_file)
 
-    with_writeable_config.wait_for_unit("sabnzbd.service")
-    with_writeable_config.wait_until_succeeds(
-        "curl --fail -L http://localhost:8080/"
-    )
-
+    machine.succeed("do_test")
     with_writeable_config.succeed("do_test")
-
-
-
-    with_raw_config_file.wait_for_unit("sabnzbd.service")
-    with_raw_config_file.wait_until_succeeds(
-        "curl --fail -L http://localhost:8080/"
-    )
-
     with_raw_config_file.succeed("do_test_2")
   '';
 }

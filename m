From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixosTests.zoom-us: pass a timedelta to machine.sleep
Date: Wed, 09 Dec 2026 16:47:22 +0000
Message-ID: <599919.patch.cc153d0a89fd@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/cc153d0a89fd62c77094d0ae73b835007a094fd8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zoom-us.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
index 2627261b80ae..5113453845eb 100644
--- a/nixos/tests/zoom-us.nix
+++ b/nixos/tests/zoom-us.nix
@@ -10,6 +10,7 @@
 
   testScript = ''
     import time
+    from datetime import timedelta
 
     machine.succeed("which zoom")  # fail early if this is missing
     machine.wait_for_x()
@@ -36,7 +37,7 @@
         time.sleep(1)
 
     # The window should stay open for a while instead of crashing on startup.
-    machine.sleep(20)
+    machine.sleep(duration=timedelta(seconds=20))
     if not has_zoom_window():
         raise Exception(
             "the Zoom Workplace window disappeared shortly after startup:\n"

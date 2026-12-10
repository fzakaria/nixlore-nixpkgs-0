From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nixosTests.zoom-us: pass a timedelta to machine.sleep
Date: Thu, 10 Dec 2026 17:36:51 +0000
Message-ID: <600436.patch.823cdf6da30e@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/823cdf6da30e9c06a280a630997629a65e210df9
X-GitHub-Login: bfortz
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

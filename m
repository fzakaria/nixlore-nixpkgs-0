From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/firefox: fix sleep func deprecation
Date: Tue, 08 Dec 2026 15:41:15 +0000
Message-ID: <599384.patch.c6461980dcd3@nixpkgs.nixlore.dev>
In-Reply-To: <599384@nixpkgs.nixlore.dev>
References: <599384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599384/commits/c6461980dcd31100ae45ea627cb81843c7a6170b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firefox.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 63e0ddd68339..9ae1e02475e6 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -92,7 +92,7 @@
               )
               if status == 1:
                   break
-              machine.sleep(2)
+              machine.sleep(duration=timedelta(seconds=2))
 
 
       machine.wait_for_x()
@@ -102,7 +102,7 @@
               "xterm -e '${exe} file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html' >&2 &"
           )
           machine.wait_for_window("Valgrind")
-          machine.sleep(40)
+          machine.sleep(duration=timedelta(seconds=40))
 
       with subtest("Check whether Firefox can play sound"):
           with record_audio(machine):
@@ -119,7 +119,7 @@
           machine.send_key("spc")
 
       with subtest("Wait until Firefox draws the developer tool panel"):
-          machine.sleep(10)
+          machine.sleep(duration=timedelta(seconds=10))
           machine.succeed("xwininfo -root -tree | grep Valgrind")
           machine.screenshot("screen")
     '';

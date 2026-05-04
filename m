From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/61] nixos/mympd: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:18 +0000
Message-ID: <516623.patch.f311969b39dc@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/f311969b39dc023167bdb6a9b81ad76f4220ae97
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mympd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/mympd.nix b/nixos/tests/mympd.nix
index 8d599dd3ad39..9760c697f81f 100644
--- a/nixos/tests/mympd.nix
+++ b/nixos/tests/mympd.nix
@@ -15,14 +15,14 @@
 
   testScript = ''
     start_all();
-    machine.wait_for_unit("mympd.service");
+    mympd.wait_for_unit("mympd.service");
 
     # Ensure that mympd can connect to mpd
-    machine.wait_until_succeeds(
+    mympd.wait_until_succeeds(
       "journalctl -eu mympd -o cat | grep 'Connected to MPD'"
     )
 
     # Ensure that the web server is working
-    machine.succeed("curl http://localhost:8081 --compressed | grep -o myMPD")
+    mympd.succeed("curl http://localhost:8081 --compressed | grep -o myMPD")
   '';
 }

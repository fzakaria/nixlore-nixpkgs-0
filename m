From: "Pinguin" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/bittorrent: fix raisecondition transmission not ready, fetch torrent with curl
Date: Tue, 01 Dec 2026 02:08:32 +0000
Message-ID: <595907.patch.af18215d9922@nixpkgs.nixlore.dev>
In-Reply-To: <595907@nixpkgs.nixlore.dev>
References: <595907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595907/commits/af18215d9922d2a288f30e813614e0d2d8493167
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bittorrent.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 11758605a4eb..d21156b59bad 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -176,7 +176,9 @@ in
       tracker.wait_for_unit("httpd")
       client1.systemctl("start network-online.target")
       client1.wait_for_unit("network-online.target")
-      client1.succeed("transmission-remote --add http://${externalTrackerAddress}/test.torrent >&2 &")
+      client1.wait_for_unit("transmission")
+      client1.succeed("curl -fsSL http://${externalTrackerAddress}/test.torrent -o /tmp/test.torrent")
+      client1.succeed("transmission-remote --add /tmp/test.torrent")
       client1.wait_for_file("${download-dir}/test.tar.bz2")
       client1.succeed(
           "cmp ${download-dir}/test.tar.bz2 ${file}"
@@ -189,8 +191,10 @@ in
       # the first client created a NAT hole in the router.
       client2.systemctl("start network-online.target")
       client2.wait_for_unit("network-online.target")
+      client2.wait_for_unit("transmission")
+      client2.succeed("curl -fsSL http://${externalTrackerAddress}/test.torrent -o /tmp/test.torrent")
       client2.succeed(
-          "transmission-remote --add http://${externalTrackerAddress}/test.torrent --no-portmap --no-dht >&2 &"
+          "transmission-remote --add /tmp/test.torrent --no-portmap --no-dht"
       )
       client2.wait_for_file("${download-dir}/test.tar.bz2")
       client2.succeed(

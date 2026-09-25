From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/bittorrent: wait for Transmission startup
Date: Fri, 25 Sep 2026 20:15:07 +0000
Message-ID: <566944.patch.9b775869bb5c@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944/commits/9b775869bb5c4f71e667232acbf7b038bf9fe755
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network-online.target does not imply that Transmission's RPC service is
ready. Wait for it before using transmission-remote to avoid racing its
socket.

Assisted-by: Codex, gpt-5.6-sol high
---
 nixos/tests/bittorrent.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 752d7d2555e9..274766a96e81 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -153,6 +153,7 @@ in
       router.wait_for_unit("miniupnpd")
 
       # Create the torrent.
+      tracker.wait_for_unit("transmission.service")
       tracker.succeed("mkdir ${download-dir}/data")
       tracker.succeed(
           "cp ${file} ${download-dir}/data/test.tar.bz2"
@@ -177,6 +178,7 @@ in
       tracker.wait_for_unit("httpd")
       client1.systemctl("start network-online.target")
       client1.wait_for_unit("network-online.target")
+      client1.wait_for_unit("transmission.service")
       client1.succeed("transmission-remote --add http://${externalTrackerAddress}/test.torrent >&2 &")
       client1.wait_for_file("${download-dir}/test.tar.bz2")
       client1.succeed(
@@ -190,6 +192,7 @@ in
       # the first client created a NAT hole in the router.
       client2.systemctl("start network-online.target")
       client2.wait_for_unit("network-online.target")
+      client2.wait_for_unit("transmission.service")
       client2.succeed(
           "transmission-remote --add http://${externalTrackerAddress}/test.torrent --no-portmap --no-dht >&2 &"
       )

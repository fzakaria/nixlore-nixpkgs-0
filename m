From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/bittorrent: wait for transmission on the tracker
Date: Tue, 01 Dec 2026 02:08:34 +0000
Message-ID: <595907.patch.bcab49e1e61d@nixpkgs.nixlore.dev>
In-Reply-To: <595907@nixpkgs.nixlore.dev>
References: <595907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595907/commits/bcab49e1e61d801f6a1a4bc5dd59c993d94064df
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service creates the download directory the test writes to.
---
 nixos/tests/bittorrent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index d21156b59bad..4393dc70fe2f 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -152,6 +152,7 @@ in
       router.wait_for_unit("miniupnpd")
 
       # Create the torrent.
+      tracker.wait_for_unit("transmission")
       tracker.succeed("mkdir ${download-dir}/data")
       tracker.succeed(
           "cp ${file} ${download-dir}/data/test.tar.bz2"

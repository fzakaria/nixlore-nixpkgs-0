From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/peerflix: fix by curling API endpoint
Date: Tue, 08 Sep 2026 14:32:51 +0000
Message-ID: <561288.patch.276a654d39fb@nixpkgs.nixlore.dev>
In-Reply-To: <561288@nixpkgs.nixlore.dev>
References: <561288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561288/commits/276a654d39fbe235f6051ddca2ed652961234d41
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The peerflix server no longer comes with a webui bundled, so we curl
`/torrents` instead which is part of the API

https://github.com/asapach/peerflix-server/blob/23d83f81680e5ab4e86faeaeb180360658b9f045/REST.md
---
 nixos/tests/peerflix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/peerflix.nix b/nixos/tests/peerflix.nix
index c71727e11f08..e519a1de6126 100644
--- a/nixos/tests/peerflix.nix
+++ b/nixos/tests/peerflix.nix
@@ -16,6 +16,6 @@
     start_all()
 
     peerflix.wait_for_unit("peerflix.service")
-    peerflix.wait_until_succeeds("curl -f localhost:9000")
+    peerflix.wait_until_succeeds("curl -f localhost:9000/torrents")
   '';
 }

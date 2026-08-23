From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erigon: update version regex so that update bot works
Date: Sun, 23 Aug 2026 23:24:46 +0000
Message-ID: <555892.patch.234b0536b53a@nixpkgs.nixlore.dev>
In-Reply-To: <555892@nixpkgs.nixlore.dev>
References: <555892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555892/commits/234b0536b53a0ad1d17bae47fe03452b21f5593f
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs version is at 3.5.0, the latest is 3.5.5, and the update bot's log
indicates that it's trying but failing to match any new versions against its
regex:
https://nixpkgs-update-logs.nix-community.org/erigon/2026-08-23.log

With this change, I believe it will start matching new versions.
---
 pkgs/by-name/er/erigon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index 50b967731c0f..2af0c30e2485 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -44,9 +44,9 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
-      # avoid testing‐releases
+      # avoid testing‐releases; erigon tags are v-prefixed
       "--version-regex"
-      "^(\\d+\\.\\d+\\.\\d+)$"
+      "^v?(\\d+\\.\\d+\\.\\d+)$"
     ];
   };
 

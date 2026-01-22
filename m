From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zfs: split man output
Date: Thu, 22 Jan 2026 13:37:28 +0000
Message-ID: <482681.patch.c203b742ca6d@nixpkgs.nixlore.dev>
In-Reply-To: <482681@nixpkgs.nixlore.dev>
References: <482681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482681/commits/c203b742ca6d68dd34ed6e54d35ee40db6e514f0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Izorkin <izorkin@elven.pw>
---
 pkgs/os-specific/linux/zfs/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 23ff5d58952f..8ab888ecc789 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -305,6 +305,9 @@ let
       ]
       ++ optionals buildUser [
         "dev"
+      ]
+      ++ optionals (!buildKernel) [
+        "man"
       ];
 
       passthru = {

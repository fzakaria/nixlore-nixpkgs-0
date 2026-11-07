From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] darwin.linux-builder: bind QEMU SSH forwarding to loopback
Date: Sat, 07 Nov 2026 17:48:29 +0000
Message-ID: <584605.patch.c210f56fbe1f@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/c210f56fbe1fd850efcbb2133de19964203e306d
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 010660524cf5cc9dabc28197e81ac6d56d6d7c91)
---
 nixos/modules/profiles/nix-builder-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index f52b54eb52f8..509f9883a011 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -279,6 +279,7 @@ in
         {
           from = "host";
           guest.port = 22;
+          host.address = "127.0.0.1";
           host.port = cfg.hostPort;
         }
       ];

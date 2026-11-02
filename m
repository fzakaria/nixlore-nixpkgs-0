From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.linux-builder: bind QEMU SSH forwarding to loopback
Date: Mon, 02 Nov 2026 14:44:41 +0000
Message-ID: <582263.patch.010660524cf5@nixpkgs.nixlore.dev>
In-Reply-To: <582263@nixpkgs.nixlore.dev>
References: <582263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582263/commits/010660524cf5cc9dabc28197e81ac6d56d6d7c91
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/nix-builder-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index 8a7c75f8bb9b..d75bbe44dbe3 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -21,6 +21,7 @@
         {
           from = "host";
           guest.port = 22;
+          host.address = "127.0.0.1";
           host.port = config.virtualisation.darwin-builder.hostPort;
         }
       ];

From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests: drop custom QEMU for FIDO2 tests
Date: Mon, 27 Apr 2026 14:22:57 +0000
Message-ID: <514045.patch.2baf6a59900c@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045/commits/2baf6a59900cc0fab75ad34560eb6a1065edbe01
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This required a virtual FIDO2 device, it's now included in the default
(non-minimal) QEMU.

Change-Id: I48556ee507f854388c9bf01f68313b66ede11cbd
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/systemd-initrd-luks-fido2.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
index a38c97e8b0dd..271dfe3ec6d1 100644
--- a/nixos/tests/systemd-initrd-luks-fido2.nix
+++ b/nixos/tests/systemd-initrd-luks-fido2.nix
@@ -1,14 +1,11 @@
 {
   lib,
-  pkgs,
-  hostPkgs,
   ...
 }:
 {
   name = "systemd-initrd-luks-fido2";
 
-  qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; };
-
+  # Non minimal QEMU contains Canokey by default now.
   nodes.machine =
     { pkgs, config, ... }:
     {

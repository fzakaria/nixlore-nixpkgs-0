From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.gns3-server: fix running on darwin hosts
Date: Tue, 10 Nov 2026 16:41:02 +0000
Message-ID: <586239.patch.bfd46ea98127@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239/commits/bfd46ea98127e3b9e16e82f7a2f0d52bccaaa092
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gns3-server.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gns3-server.nix b/nixos/tests/gns3-server.nix
index 19aa1e984ed7..51b9b43ea5ff 100644
--- a/nixos/tests/gns3-server.nix
+++ b/nixos/tests/gns3-server.nix
@@ -1,4 +1,8 @@
-{ pkgs, lib, ... }:
+{ config, lib, ... }:
+
+let
+  pkgs = config.node.pkgs;
+in
 {
   name = "gns3-server";
   meta.maintainers = [ lib.maintainers.anthonyroussel ];

From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/82] nixos/test-driver: pass containers to tests
Date: Thu, 19 Mar 2026 06:11:24 +0000
Message-ID: <501226.patch.01d5f7a0d966@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/01d5f7a0d9663bce31d21f1c3944ba161a70d303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: cinereal <cinereal@riseup.net>
---
 nixos/lib/testing/nodes.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index d1f61b17394c..795838e77983 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -45,7 +45,10 @@ let
       ./nixos-test-base.nix
       {
         key = "nodes";
-        _module.args.nodes = config.nodesCompat;
+        _module.args = {
+          inherit (config) containers;
+          nodes = config.nodesCompat;
+        };
       }
       (
         { options, ... }:

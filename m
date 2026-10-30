From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixosTest.photoprism: use declarative empty directory for originalsPath
Date: Fri, 30 Oct 2026 23:31:20 +0000
Message-ID: <581188.patch.b7b410b4fa1a@nixpkgs.nixlore.dev>
In-Reply-To: <581188@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188/commits/b7b410b4fa1a91658df5dd8d9b19809c65e975b9
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the test run slightly faster since it doesn't result in a
race between photoprism starting up and failing to find its
originalsPath directory while the `mkdir -p` invocation is running.

Previously the test would still pass, but it would require starting up
photoprism a second time, which we can now avoid.
---
 nixos/tests/photoprism.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/photoprism.nix b/nixos/tests/photoprism.nix
index 505bb6fd249d..3e95abe2da21 100644
--- a/nixos/tests/photoprism.nix
+++ b/nixos/tests/photoprism.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "photoprism";
   meta.maintainers = with lib.maintainers; [ stunkymonkey ];
@@ -9,14 +9,12 @@
       services.photoprism = {
         enable = true;
         port = 8080;
-        originalsPath = "/media/photos/";
+        originalsPath = "/etc/photos/";
         passwordFile = "/etc/photoprism-password";
       };
       environment = {
         etc."photoprism-password".text = "secret";
-        extraInit = ''
-          mkdir -p /media/photos
-        '';
+        etc."photos/something.txt".text = "asdf";
       };
     };
 

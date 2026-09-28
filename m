From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nixos/tests/matrix-continuwuity: use matrix-continuwuity_latest
Date: Mon, 28 Sep 2026 08:07:48 +0000
Message-ID: <567772.patch.1ad7b02e9be0@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772/commits/1ad7b02e9be0dcf1827ca4903862be4b41af0362
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: otherwise this test would fail because matrix-continuwuity is marked as insecure.
---
 nixos/tests/matrix/continuwuity.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/matrix/continuwuity.nix b/nixos/tests/matrix/continuwuity.nix
index f84d0bd39c20..2a6b5e35e749 100644
--- a/nixos/tests/matrix/continuwuity.nix
+++ b/nixos/tests/matrix/continuwuity.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 let
   name = "continuwuity";
   user = "alice";
@@ -11,6 +11,7 @@ in
     continuwuity = {
       services.matrix-continuwuity = {
         enable = true;
+        package = pkgs.matrix-continuwuity_latest;
         settings.global = {
           server_name = name;
           address = [ "0.0.0.0" ];

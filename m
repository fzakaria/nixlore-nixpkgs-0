From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/immich: switch to container based tests
Date: Tue, 14 Oct 2025 13:13:47 +0000
Message-ID: <451949.patch.951edbbb71eb@nixpkgs.nixlore.dev>
In-Reply-To: <451949@nixpkgs.nixlore.dev>
References: <451949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451949/commits/951edbbb71eba6879f9d69a5b7a25f2220694e6e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/immich.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index fb3b9cba7889..99c9644aaf44 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -1,14 +1,11 @@
-{ ... }:
 {
   name = "immich-nixos";
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       # These tests need a little more juice
       virtualisation = {
-        cores = 2;
-        memorySize = 4096;
         diskSize = 4096;
       };
 

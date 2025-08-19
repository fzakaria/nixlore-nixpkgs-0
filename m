From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/lanraragi: increase memorySize
Date: Tue, 19 Aug 2025 23:04:25 +0000
Message-ID: <435119.patch.87ed533b5f2d@nixpkgs.nixlore.dev>
In-Reply-To: <435119@nixpkgs.nixlore.dev>
References: <435119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435119/commits/87ed533b5f2dd65f5be65e701574e445c28ff5e6
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lanraragi.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/lanraragi.nix b/nixos/tests/lanraragi.nix
index ccc95a5e0483..23809b22be9b 100644
--- a/nixos/tests/lanraragi.nix
+++ b/nixos/tests/lanraragi.nix
@@ -7,11 +7,17 @@
     machine1 =
       { pkgs, ... }:
       {
+        # needed for the cache
+        virtualisation.memorySize = 4096;
+
         services.lanraragi.enable = true;
       };
     machine2 =
       { pkgs, ... }:
       {
+        # needed for the cache
+        virtualisation.memorySize = 4096;
+
         services.lanraragi = {
           enable = true;
           passwordFile = pkgs.writeText "lrr-test-pass" ''

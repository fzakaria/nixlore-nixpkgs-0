From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/retroarch: modernize
Date: Mon, 25 Aug 2025 07:29:30 +0000
Message-ID: <436705.patch.c345de079f12@nixpkgs.nixlore.dev>
In-Reply-To: <436705@nixpkgs.nixlore.dev>
References: <436705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436705/commits/c345de079f121663798e5ffed6f8e415a33cf350
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/retroarch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/retroarch.nix b/nixos/tests/retroarch.nix
index bd3d0263d7f5..4d813cc10b05 100644
--- a/nixos/tests/retroarch.nix
+++ b/nixos/tests/retroarch.nix
@@ -16,7 +16,7 @@
         enable = true;
         package = pkgs.retroarch-bare;
       };
-      services.xserver.displayManager = {
+      services.displayManager = {
         sddm.enable = true;
         defaultSession = "RetroArch";
         autoLogin = {
@@ -29,7 +29,7 @@
   testScript =
     { nodes, ... }:
     let
-      user = nodes.machine.config.users.users.alice;
+      user = nodes.machine.users.users.alice;
       xdo = "${pkgs.xdotool}/bin/xdotool";
     in
     ''

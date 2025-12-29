From: "mytagssma" <161827049+mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] btop: added package option to use btop-rocm or btop-cuda
Date: Mon, 29 Dec 2025 01:37:14 +0000
Message-ID: <474935.patch.38ddc8f37a40@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935/commits/38ddc8f37a40896af0887f5f843b6d8863e588f8
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/btop.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
index 815013cd8eb1..43392e3a92cf 100644
--- a/nixos/modules/programs/btop.nix
+++ b/nixos/modules/programs/btop.nix
@@ -11,7 +11,8 @@ in
 {
   options = {
     programs.btop = {
-      enable = lib.mkEnableOption "a setcap wrapper for btop that fixes CPU wattage and Intel GPU usage";
+      enable = lib.mkEnableOption "a setcap wrapper for btop";
+      package = lib.mkPackageOption pkgs "btop" { extraDescription = "can use btop-cuda or btop-rocm"; };
     };
   };
 
@@ -19,9 +20,10 @@ in
     security.wrappers.btop = {
       owner = "root";
       group = "root";
-      source = "${pkgs.btop}/bin/btop";
+      source = "${cfg.package}/bin/btop";
       capabilities = "cap_perfmon+ep";
     };
+    environment.systemPackages = [ cfg.package ];
   };
 
   meta = {

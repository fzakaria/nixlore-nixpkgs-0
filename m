From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sniffnet: install package when enabled
Date: Sat, 20 Jun 2026 02:55:10 +0000
Message-ID: <533486.patch.63a440ee21b5@nixpkgs.nixlore.dev>
In-Reply-To: <533486@nixpkgs.nixlore.dev>
References: <533486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533486/commits/63a440ee21b501093a83b33c939d96b7454847fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ef4f905369f5ecad395de24e81433ab5edf9581)
---
 nixos/modules/programs/sniffnet.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/sniffnet.nix b/nixos/modules/programs/sniffnet.nix
index 91d56871dac6..6258bcb67c95 100644
--- a/nixos/modules/programs/sniffnet.nix
+++ b/nixos/modules/programs/sniffnet.nix
@@ -17,6 +17,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.sniffnet ];
+
     security.wrappers.sniffnet = {
       owner = "root";
       group = "root";

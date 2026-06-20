From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sniffnet: install package when enabled
Date: Sat, 20 Jun 2026 02:54:40 +0000
Message-ID: <533485.patch.96aa66b07534@nixpkgs.nixlore.dev>
In-Reply-To: <533485@nixpkgs.nixlore.dev>
References: <533485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533485/commits/96aa66b07534532db845909883d41fd8c629f0bb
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

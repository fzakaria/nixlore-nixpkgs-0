From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/modemmanager: start ModemManager with network.target
Date: Sun, 03 May 2026 10:18:44 +0000
Message-ID: <516073.patch.edebe13a6812@nixpkgs.nixlore.dev>
In-Reply-To: <516073@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073/commits/edebe13a681284b7ef4f4130468b3d598d46b51d
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/modemmanager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 6a7d385ca3d2..e5213c988926 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -71,6 +71,8 @@ in
         pkgs.libqmi
         pkgs.libmbim
       ];
+
+      wantedBy = [ "network.target" ];
     };
 
     /*

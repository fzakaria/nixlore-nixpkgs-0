From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/modemmanager: start ModemManager with network-online.target
Date: Sun, 26 Apr 2026 23:09:23 +0000
Message-ID: <513813.patch.59f30460eb16@nixpkgs.nixlore.dev>
In-Reply-To: <513813@nixpkgs.nixlore.dev>
References: <513813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513813/commits/59f30460eb160f29041f6d3cfd54bd7ed09eca52
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/modemmanager.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 99c4083462a1..5c7bd325b661 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -71,6 +71,9 @@ in
         pkgs.libqmi
         pkgs.libmbim
       ];
+
+      # systemd-networkd doesn't start ModemManager when required
+      wantedBy = lib.mkIf useNetworkd [ "network-online.target" ];
     };
 
     /*

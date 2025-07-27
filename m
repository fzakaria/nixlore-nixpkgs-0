From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/greetd: enable services.displayManager
Date: Sun, 27 Jul 2025 14:35:05 +0000
Message-ID: <428851.patch.2378b1b1cd16@nixpkgs.nixlore.dev>
In-Reply-To: <428851@nixpkgs.nixlore.dev>
References: <428851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428851/commits/2378b1b1cd16b35d66b5d7596ae6bfa83884a943
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/greetd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index bb1e45c8adfe..f79b9c5691f2 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -116,7 +116,9 @@ in
       wantedBy = [ "graphical.target" ];
     };
 
-    systemd.defaultUnit = "graphical.target";
+    # Set up environment to run whatever greeter is chosen
+    # See https://github.com/NixOS/nixpkgs/pull/428803#issuecomment-3124443850
+    services.displayManager.enable = true;
 
     # Create directories potentially required by supported greeters
     # See https://github.com/NixOS/nixpkgs/issues/248323

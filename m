From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/48] nixos/getty: use 'or false' for boot.isContainer read
Date: Tue, 07 Apr 2026 21:43:14 +0000
Message-ID: <507740.patch.93f9592c2c5b@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/93f9592c2c5bb9aca8c32d42e6657db31bddc20a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.isContainer is defined in virtualisation/nixos-containers.nix.
Guard reads so this module works without the containers module loaded.
---
 nixos/modules/services/ttys/getty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 693716e738d7..7f6313936369 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -211,7 +211,7 @@ in
       ];
       serviceConfig.Restart = "always";
       restartIfChanged = false;
-      enable = mkDefault config.boot.isContainer;
+      enable = mkDefault (config.boot.isContainer or false);
     };
 
     environment.etc.issue = mkDefault {

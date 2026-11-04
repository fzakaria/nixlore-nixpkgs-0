From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/displaylink: fix eval after by-name migration
Date: Wed, 04 Nov 2026 14:19:57 +0000
Message-ID: <583197.patch.49338c8a4f1e@nixpkgs.nixlore.dev>
In-Reply-To: <583197@nixpkgs.nixlore.dev>
References: <583197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583197/commits/49338c8a4f1eea1e59c9caf4173b9fc7247d76d0
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/displaylink.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index 6d7f12e1fd27..49bae944ff12 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -11,7 +11,7 @@ let
   evdi = config.boot.kernelPackages.evdi;
 
   displaylink = pkgs.displaylink.override {
-    inherit evdi;
+    linuxPackages = config.boot.kernelPackages;
   };
 
 in

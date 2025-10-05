From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/cosmic-greeter: install cosmic-comp, cosmic-greeter by default
Date: Sun, 05 Oct 2025 13:07:44 +0000
Message-ID: <448844.patch.8e0bb5c7199d@nixpkgs.nixlore.dev>
In-Reply-To: <448844@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844/commits/8e0bb5c7199d9b4b4f7dc3871c024fb852b0083c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/cosmic-greeter.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index 53fd3ace5f31..35b772ff55ba 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -24,6 +24,11 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      pkgs.cosmic-comp
+      cfg.package
+    ];
+
     services.greetd = {
       enable = true;
       settings = {

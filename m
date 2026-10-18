From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/umbriel: fix missing link to shared effects path
Date: Sun, 18 Oct 2026 10:23:16 +0000
Message-ID: <575556.patch.fcd6949f4b39@nixpkgs.nixlore.dev>
In-Reply-To: <575556@nixpkgs.nixlore.dev>
References: <575556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575556/commits/fcd6949f4b3988b4d8a2df414bfd534b6f9ef18b
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/umbriel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/umbriel.nix b/nixos/modules/programs/wayland/umbriel.nix
index 3d1662f64894..9ad458505a78 100644
--- a/nixos/modules/programs/wayland/umbriel.nix
+++ b/nixos/modules/programs/wayland/umbriel.nix
@@ -18,6 +18,7 @@ in
     lib.mkMerge [
       {
         environment.systemPackages = [ cfg.package ];
+        environment.pathsToLink = [ "/share/umbriel/effects" ];
         services.displayManager.sessionPackages = [ cfg.package ];
         systemd.packages = [ cfg.package ];
 

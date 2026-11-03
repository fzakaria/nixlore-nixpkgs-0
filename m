From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pipewire: deprecate jack.enable
Date: Tue, 03 Nov 2026 15:21:36 +0000
Message-ID: <582717.patch.77605d42767c@nixpkgs.nixlore.dev>
In-Reply-To: <582717@nixpkgs.nixlore.dev>
References: <582717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582717/commits/77605d42767c09e91d4091ca75e847dabd77ecb4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the other remaining use of global LD_LIBRARY_PATH in nixos.
---
 nixos/modules/services/desktops/pipewire/pipewire.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 91d834ceb2c5..951e2e4a29c9 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -393,6 +393,8 @@ in
       }
     ];
 
+    warnings = lib.optional cfg.jack.enable "`services.pipewire.jack.enable` is deprecated, because it introduces global impurity via `LD_LIBRARY_PATH`. Use the `pw-jack` wrapper from `pipewire.jack` where necessary instead.";
+
     environment.systemPackages = [ cfg.package ] ++ optional cfg.jack.enable jack-libs;
 
     systemd.packages = [ cfg.package ];

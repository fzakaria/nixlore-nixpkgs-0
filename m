From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/48] nixos/systemd: use 'or {}' for config.networking.proxy.envVars read
Date: Tue, 07 Apr 2026 21:43:38 +0000
Message-ID: <507740.patch.f8c5177241ab@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/f8c5177241ab120a302fb119fcdd54689887fad8
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.networking.proxy.envVars is defined in config/networking.nix.
Guard the read in systemd.nix so it works without networking.nix
loaded — e.g. for container profiles that inherit host networking.
---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9b10b6e70ac6..4f49d69ea437 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -248,7 +248,7 @@ let
     "factory-reset.target.wants"
   ];
 
-  proxy_env = config.networking.proxy.envVars;
+  proxy_env = config.networking.proxy.envVars or { };
 
   json = pkgs.formats.json { };
 

From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: Expose soju.conf in /etc
Date: Fri, 14 Aug 2026 17:38:20 +0000
Message-ID: <552720.patch.3ac1d5191758@nixpkgs.nixlore.dev>
In-Reply-To: <552720@nixpkgs.nixlore.dev>
References: <552720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552720/commits/3ac1d51917581f3807610b8991c40cb8fd206dd2
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/soju.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index b10cf91ecb83..b42ebf065511 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -139,6 +139,7 @@ in
     ];
 
     environment.systemPackages = [ sojuctl ];
+    environment.etc."soju.conf".source = cfg.configFile;
 
     systemd.services.soju = {
       description = "soju IRC bouncer";

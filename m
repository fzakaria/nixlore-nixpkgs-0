From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yazi: preserve user config discovery with empty settings
Date: Sat, 05 Sep 2026 11:36:39 +0000
Message-ID: <560190.patch.f5936a7aaa26@nixpkgs.nixlore.dev>
In-Reply-To: <560190@nixpkgs.nixlore.dev>
References: <560190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560190/commits/f5936a7aaa26e2fdad83a81e1c538864b6934369
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6 Astra)
---
 nixos/modules/programs/yazi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index ffab1747d991..2ab8d0ef628c 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -103,11 +103,11 @@ in
     environment.systemPackages = [
       (cfg.package.override {
         inherit (cfg)
-          settings
           initLua
           plugins
           flavors
           ;
+        settings = lib.filterAttrs (_: value: value != { }) cfg.settings;
       })
     ];
   };

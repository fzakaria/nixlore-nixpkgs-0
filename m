From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/75] nixos/sanoid: remove lib.mapAttrs noop
Date: Mon, 22 Sep 2025 23:31:49 +0000
Message-ID: <445357.patch.a0dc69e02ebd@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/a0dc69e02ebd87c85dc013380d0106d1fae951c6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/sanoid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index b8b64075b1d5..be8235d6cc9f 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -250,7 +250,7 @@ in
   config = lib.mkIf cfg.enable {
     services.sanoid.settings = lib.mkMerge [
       (lib.mapAttrs' (d: v: lib.nameValuePair ("template_" + d) v) cfg.templates)
-      (lib.mapAttrs (d: v: v) cfg.datasets)
+      cfg.datasets
     ];
 
     systemd.services.sanoid = {

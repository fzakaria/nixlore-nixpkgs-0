From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pcscd: fix eval
Date: Mon, 11 Aug 2025 18:57:13 +0000
Message-ID: <432898.patch.d56d26bf3035@nixpkgs.nixlore.dev>
In-Reply-To: <432898@nixpkgs.nixlore.dev>
References: <432898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432898/commits/d56d26bf30359f889d974aee3da463094e8c04f6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/pcscd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 451952070b72..10229c468740 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -112,7 +112,7 @@ in
       environment = {
         PCSCLITE_HP_DROPDIR = pluginEnv;
 
-        PCSCLITE_FILTER_IGNORE_READER_NAMES = lib.mkIf (cfg.ignoreReaderNames) (
+        PCSCLITE_FILTER_IGNORE_READER_NAMES = lib.mkIf (cfg.ignoreReaderNames != [ ]) (
           lib.concatStringsSep ":" cfg.ignoreReaderNames
         );
 

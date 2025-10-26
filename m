From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nixos/encrypted-devices: lib.foldr -> lib.any
Date: Sun, 26 Oct 2025 11:12:59 +0000
Message-ID: <455792.patch.6a5afb295eb2@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/6a5afb295eb2eeba06c55d3618e08e69c59a0351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/encrypted-devices.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index a21d97a52be3..fdbd8b18a894 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -23,7 +23,7 @@ let
     else
       filter (dev: dev.encrypted.keyFile == null) encDevs;
 
-  anyEncrypted = foldr (j: v: v || j.encrypted.enable) false encDevs;
+  anyEncrypted = any (j: j.encrypted.enable) encDevs;
 
   encryptedFSOptions = {
 

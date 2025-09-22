From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/75] nixos/encrypted-devices: lib.foldr -> lib.any
Date: Mon, 22 Sep 2025 23:31:20 +0000
Message-ID: <445357.patch.0688648efd23@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/0688648efd23ccf4e1bbf49060ecdbc02e0612f6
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
 

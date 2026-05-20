From: "viserctul" <viserctul@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inputplumber: fix config files not linked by default
Date: Wed, 20 May 2026 14:04:51 +0000
Message-ID: <522249.patch.a21a33f50d4c@nixpkgs.nixlore.dev>
In-Reply-To: <522249@nixpkgs.nixlore.dev>
References: <522249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522249/commits/a21a33f50d4c9c9d4bf203ae386f8594520f77a9
X-GitHub-Login: viserctul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/inputplumber.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/inputplumber.nix b/nixos/modules/services/hardware/inputplumber.nix
index ebefa3263961..fa281b94261f 100644
--- a/nixos/modules/services/hardware/inputplumber.nix
+++ b/nixos/modules/services/hardware/inputplumber.nix
@@ -16,6 +16,7 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
+    environment.pathsToLink = [ "/share/inputplumber" ];
 
     systemd.services.inputplumber = {
       description = "InputPlumber Service";

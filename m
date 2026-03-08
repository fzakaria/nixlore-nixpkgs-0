From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pocket-id: add delay between restarts
Date: Sun, 08 Mar 2026 15:34:38 +0000
Message-ID: <497937.patch.f2b49d77d89b@nixpkgs.nixlore.dev>
In-Reply-To: <497937@nixpkgs.nixlore.dev>
References: <497937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497937/commits/f2b49d77d89b0aa2a64bfce0f2d8615497326568
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index 65f9468f7e7e..23673f54d981 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -223,6 +223,7 @@ in
             ${getExe cfg.package}
           '';
           Restart = "always";
+          RestartSec = 1;
           EnvironmentFile = [
             cfg.environmentFile
             settingsFile

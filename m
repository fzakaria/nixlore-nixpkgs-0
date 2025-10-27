From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glance: start after nss to fix invalid user 'glance' error
Date: Mon, 27 Oct 2025 11:22:56 +0000
Message-ID: <456164.patch.4ba4852f230f@nixpkgs.nixlore.dev>
In-Reply-To: <456164@nixpkgs.nixlore.dev>
References: <456164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456164/commits/4ba4852f230fe52fe8df0085100bb8d1f1af3b42
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/glance.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index 5541158d3310..6cccc83ebaa0 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -172,7 +172,14 @@ in
     systemd.services.glance = {
       description = "Glance feed dashboard server";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      # adding nss-user-lookup.target is a fix for https://github.com/NixOS/nixpkgs/issues/409348
+      after = [
+        "network.target"
+        "nss-user-lookup.target"
+      ];
+      requires = [
+        "nss-user-lookup.target"
+      ];
       path = [ pkgs.replace-secret ];
 
       serviceConfig = {

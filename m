From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] nixos/h2o: lib.concatLists map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:05 +0000
Message-ID: <455788.patch.134c645a2cce@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/134c645a2cce9e851286e11decebced226848c43
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/h2o/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 331c31fefc9b..683bff771d3e 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -434,7 +434,7 @@ in
     systemd.services.h2o = {
       description = "H2O HTTP server";
       wantedBy = [ "multi-user.target" ];
-      wants = lib.concatLists (map (certName: [ "acme-${certName}.service" ]) acmeCertNames.all);
+      wants = lib.concatMap (certName: [ "acme-${certName}.service" ]) acmeCertNames.all;
       # Since H2O will be hosting the challenges, H2O must be started
       before = builtins.map (certName: "acme-order-renew-${certName}.service") acmeCertNames.all;
       after = [

From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lasuite-meet: make `settings` lazy!
Date: Thu, 09 Oct 2025 14:45:38 +0000
Message-ID: <450327.patch.aeb2db1591ca@nixpkgs.nixlore.dev>
In-Reply-To: <450327@nixpkgs.nixlore.dev>
References: <450327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450327/commits/aeb2db1591ca426db9f60b78770cfd9f1feb16e6
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-meet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
index c1f1007c2886..32fe78e29647 100644
--- a/nixos/modules/services/web-apps/lasuite-meet.nix
+++ b/nixos/modules/services/web-apps/lasuite-meet.nix
@@ -187,7 +187,7 @@ in
 
     settings = mkOption {
       type = types.submodule {
-        freeformType = types.attrsOf (
+        freeformType = types.lazyAttrsOf (
           types.nullOr (
             types.oneOf [
               types.str

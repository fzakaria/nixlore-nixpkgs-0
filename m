From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/zammad: use lib.mkDefault for forceSSL
Date: Fri, 06 Nov 2026 10:59:27 +0000
Message-ID: <583972.patch.5cf83490870b@nixpkgs.nixlore.dev>
In-Reply-To: <583972@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972/commits/5cf83490870bf858158042762c99dea67694a0dc
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to turn this off without having to use lib.mkForce.
---
 nixos/modules/services/development/zammad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 0f334975df12..dafd62669e9e 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -275,7 +275,7 @@ in
       nginx = lib.mkIf cfg.nginx.configure {
         enable = true;
         virtualHosts."${cfg.nginx.domain}" = {
-          forceSSL = true;
+          forceSSL = lib.mkDefault true;
           locations = {
             "/" = {
               proxyPass = "http://127.0.0.1:${toString config.services.zammad.port}";

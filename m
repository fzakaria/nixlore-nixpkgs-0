From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/zammad: use lib.mkDefault for forceSSL
Date: Thu, 26 Nov 2026 15:20:49 +0000
Message-ID: <593683.patch.1a83ea0818eb@nixpkgs.nixlore.dev>
In-Reply-To: <593683@nixpkgs.nixlore.dev>
References: <593683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593683/commits/1a83ea0818ebdfdbcec60d5cb329106557f8bd7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to turn this off without having to use lib.mkForce.

(cherry picked from commit 5cf83490870bf858158042762c99dea67694a0dc)
---
 nixos/modules/services/development/zammad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index f60a8e988534..00fcb020ec24 100644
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

From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/zammad: add proxy_http_version
Date: Fri, 06 Mar 2026 09:58:52 +0000
Message-ID: <497156.patch.2026cc161461@nixpkgs.nixlore.dev>
In-Reply-To: <497156@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156/commits/2026cc161461fe22ec50efb6d0f4a2559d4ab3bc
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/zammad/zammad/blob/3790ddc89e8ae9d95f8239cc65e6b5f980ad1ef6/BREAKING_CHANGES.md#nginx-configuration-update this is required for Zammad 7.0.
---
 nixos/modules/services/development/zammad.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 6b91626c07da..8887c7b74b67 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -279,6 +279,7 @@ in
           locations = {
             "/" = {
               proxyPass = "http://127.0.0.1:${toString config.services.zammad.port}";
+              recommendedProxySettings = true;
               root = "${config.services.zammad.package}/public/";
               extraConfig = # nginx
                 ''

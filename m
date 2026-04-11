From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/zammad: add proxy_http_version
Date: Sat, 11 Apr 2026 09:41:13 +0000
Message-ID: <508917.patch.4e68178dd44c@nixpkgs.nixlore.dev>
In-Reply-To: <508917@nixpkgs.nixlore.dev>
References: <508917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508917/commits/4e68178dd44cd320568fce3a4b38951d85b42b44
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/zammad/zammad/blob/3790ddc89e8ae9d95f8239cc65e6b5f980ad1ef6/BREAKING_CHANGES.md#nginx-configuration-update this is required for Zammad 7.0.

(cherry picked from commit 2026cc161461fe22ec50efb6d0f4a2559d4ab3bc)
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

From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/nbd: unset user and group in config
Date: Fri, 01 May 2026 00:06:06 +0000
Message-ID: <515240.patch.91045aadd980@nixpkgs.nixlore.dev>
In-Reply-To: <515240@nixpkgs.nixlore.dev>
References: <515240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515240/commits/91045aadd9808ef5bb3af9fc4d71e4abc206ab2d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service is already running under root, nbd-server doesn't have to
set user and groups again. And setgroups is failing in the systemd
sandbox.
---
 nixos/modules/services/networking/nbd.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
index 1fcbc1969543..457c423aa89b 100644
--- a/nixos/modules/services/networking/nbd.nix
+++ b/nixos/modules/services/networking/nbd.nix
@@ -36,8 +36,6 @@ let
     generic = (
       cfg.server.extraOptions
       // {
-        user = "root";
-        group = "root";
         port = cfg.server.listenPort;
       }
       // (optionalAttrs (cfg.server.listenAddress != null) {

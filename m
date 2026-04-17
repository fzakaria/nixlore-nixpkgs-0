From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] baikal: don't hard-code nginx user in service
Date: Fri, 17 Apr 2026 02:13:39 +0000
Message-ID: <510765.patch.c8d883c148a1@nixpkgs.nixlore.dev>
In-Reply-To: <510765@nixpkgs.nixlore.dev>
References: <510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510765/commits/c8d883c148a161014b4ccbd891054114c5a2605a
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/baikal.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
index 1c3f89c510d2..568f250df0df 100644
--- a/nixos/modules/services/web-apps/baikal.nix
+++ b/nixos/modules/services/web-apps/baikal.nix
@@ -57,8 +57,8 @@ in
           "BAIKAL_PATH_SPECIFIC" = "/var/lib/baikal/specific/";
         };
         settings = lib.mapAttrs (name: lib.mkDefault) {
-          "listen.owner" = "nginx";
-          "listen.group" = "nginx";
+          "listen.owner" = config.services.nginx.user;
+          "listen.group" = config.services.nginx.group;
           "listen.mode" = "0600";
           "pm" = "dynamic";
           "pm.max_children" = 75;

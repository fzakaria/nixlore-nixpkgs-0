From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/reframe: use lib.mapAttrs' for environment.etc
Date: Thu, 07 May 2026 23:08:16 +0000
Message-ID: <517844.patch.ad8a0475ba1f@nixpkgs.nixlore.dev>
In-Reply-To: <517844@nixpkgs.nixlore.dev>
References: <517844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517844/commits/ad8a0475ba1f38c96b138a2661f732dc158fa4ee
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, sorry for not testing!

Assisted-by: pi:gpt-5.3-codex
---
 nixos/modules/services/networking/reframe.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/reframe.nix b/nixos/modules/services/networking/reframe.nix
index 6dbabc75957f..126cc24f4dae 100644
--- a/nixos/modules/services/networking/reframe.nix
+++ b/nixos/modules/services/networking/reframe.nix
@@ -173,7 +173,7 @@ in
       description = "ReFrame Remote Desktop";
     };
     users.groups.reframe = { };
-    environment.etc = builtins.mapAttrs' (
+    environment.etc = lib.mapAttrs' (
       name: value:
       lib.nameValuePair "reframe/${name}.conf" {
         mode = "0644";

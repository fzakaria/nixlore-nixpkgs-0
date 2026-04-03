From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] stash: keep `jwtSecretKeyFile` and `sessionStoreKeyFile` as aliases
Date: Fri, 03 Apr 2026 16:53:31 +0000
Message-ID: <506343.patch.a7e48c513dd2@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/a7e48c513dd268a8c334a5ac13cd57048a3e08e0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contract change renamed these options to `jwtSecretKey` and
`sessionStoreKey`. Without an alias, configurations that set the old
names fail to evaluate. Add `mkRenamedOptionModule` for both.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz
---
 nixos/modules/services/web-apps/stash.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 7726c2e71d04..01fb29916f33 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -436,6 +436,17 @@ in
     maintainers = with lib.maintainers; [ DrakeTDL ];
   };
 
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "stash" "jwtSecretKeyFile" ]
+      [ "services" "stash" "jwtSecretKey" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "stash" "sessionStoreKeyFile" ]
+      [ "services" "stash" "sessionStoreKey" ]
+    )
+  ];
+
   options = {
     services.stash = {
       enable = mkEnableOption "stash";

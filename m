From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: add warning for unequal user for immich and postgres
Date: Sun, 31 May 2026 09:08:06 +0000
Message-ID: <526259.patch.dffc7efe71fc@nixpkgs.nixlore.dev>
In-Reply-To: <526259@nixpkgs.nixlore.dev>
References: <526259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526259/commits/dffc7efe71fcd40dfe2169241f61a1af1b561ee9
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply setting `services.immich.user` will likely lead to an error from postgres. Something like this one:

```
PostgresError: must be owner of database immich
```
---
 nixos/modules/services/web-apps/immich.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index eaa0e3b0b403..c6f5f7dc3ab5 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -278,6 +278,16 @@ in
       }
     ];
 
+    warnings =
+      [ ]
+      ++ lib.optionals (cfg.user != cfg.database.user) [
+        ''
+          `config.services.immich.user` != `config.services.immich.database.user`: There will be likely a postgres error.
+          Make sure that `config.services.immich.database.user` and `config.services.immich.database.name` are correctly set!
+          Usually they should have the same value as `config.services.immich.user`.
+        ''
+      ];
+
     services.postgresql = mkIf cfg.database.enable {
       enable = true;
       ensureDatabases = mkIf cfg.database.createDB [ cfg.database.name ];

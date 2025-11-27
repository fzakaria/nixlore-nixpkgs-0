From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ncps: support sign narinfo option
Date: Thu, 27 Nov 2025 00:24:58 +0000
Message-ID: <465436.patch.eba6ebf9e61f@nixpkgs.nixlore.dev>
In-Reply-To: <465436@nixpkgs.nixlore.dev>
References: <465436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465436/commits/eba6ebf9e61fe0453196bc02ccbda9fb34ff954d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bd3493d361e66a59ea6f59f4ed69beb480bcba8)
---
 nixos/modules/services/networking/ncps.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index ebc3af2cec0f..83161c051b5d 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -48,6 +48,7 @@ let
       "--cache-lru-schedule-timezone='${cfg.cache.lru.scheduleTimeZone}'"
     ])
     ++ (lib.optional (cfg.cache.secretKeyPath != null) "--cache-secret-key-path='%d/secretKey'")
+    ++ (lib.optional (!cfg.cache.signNarinfo) "--cache-sign-narinfo='false'")
     ++ (lib.forEach cfg.upstream.caches (url: "--upstream-cache='${url}'"))
     ++ (lib.forEach cfg.upstream.publicKeys (pk: "--upstream-public-key='${pk}'"))
     ++ (lib.optional (cfg.netrcFile != null) "--netrc-file='${cfg.netrcFile}'")
@@ -180,6 +181,15 @@ in
             The path to the temporary directory that is used by the cache to download NAR files
           '';
         };
+
+        signNarinfo = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          example = "false";
+          description = ''
+            Whether to sign narInfo files or passthru as-is from upstream
+          '';
+        };
       };
 
       server = {

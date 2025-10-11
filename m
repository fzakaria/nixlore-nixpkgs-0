From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/90] nixos/ncps: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:02 +0000
Message-ID: <450933.patch.4ffdafbe5e3e@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/4ffdafbe5e3e1e2e3380ee66c2d9411f53d89ef5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncps.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index ebc3af2cec0f..49c0405b98f7 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -113,7 +113,7 @@ in
         };
 
         dataPath = lib.mkOption {
-          type = lib.types.str;
+          type = lib.types.path;
           default = "/var/lib/ncps";
           description = ''
             The local directory for storing configuration and cached store paths
@@ -165,7 +165,7 @@ in
         };
 
         secretKeyPath = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
+          type = lib.types.nullOr lib.types.path;
           default = null;
           description = ''
             The path to load the secretKey for signing narinfos. Leave this
@@ -174,7 +174,7 @@ in
         };
 
         tempPath = lib.mkOption {
-          type = lib.types.str;
+          type = lib.types.path;
           default = "/tmp";
           description = ''
             The path to the temporary directory that is used by the cache to download NAR files

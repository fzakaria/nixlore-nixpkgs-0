From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pinchflat: add option to override timeZone
Date: Mon, 15 Sep 2025 19:07:39 +0000
Message-ID: <443248.patch.3b58be431985@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248/commits/3b58be43198574ec45b1a40623e75b3afe00c7af
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rationale is not everyone did setup a global timeZone.
---
 nixos/modules/services/misc/pinchflat.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
index a4eee7463697..737d9a0b4807 100644
--- a/nixos/modules/services/misc/pinchflat.nix
+++ b/nixos/modules/services/misc/pinchflat.nix
@@ -78,6 +78,17 @@ in
         '';
       };
 
+      timeZone = lib.mkOption {
+        default = null;
+        type = lib.types.str;
+        example = "America/New_York";
+        description = ''
+          The time zone used in pinchflat.
+
+          By default, it is the global time zone set in `time.timeZone`.
+        '';
+      };
+
       extraConfig = mkOption {
         type =
           with types;
@@ -147,7 +158,7 @@ in
         StateDirectory = baseNameOf stateDir;
         Environment = [
           "PORT=${builtins.toString cfg.port}"
-          "TZ=${config.time.timeZone}"
+          "TZ=${cfg.timeZone or config.time.timeZone}"
           "MEDIA_PATH=${cfg.mediaDir}"
           "CONFIG_PATH=${stateDir}"
           "DATABASE_PATH=${stateDir}/db/pinchflat.db"

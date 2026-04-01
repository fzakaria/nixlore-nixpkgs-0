From: "favonia" <favonia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cloudflare-ddns: default to the system time zone
Date: Wed, 01 Apr 2026 00:34:41 +0000
Message-ID: <505505.patch.2d0153119c3a@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505/commits/2d0153119c3a99ceca84be29c3101dd63dc168cf
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-ddns.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
index 31a4665d4b87..722e31b669c6 100644
--- a/nixos/modules/services/networking/cloudflare-ddns.nix
+++ b/nixos/modules/services/networking/cloudflare-ddns.nix
@@ -160,10 +160,13 @@ in
 
     tz = lib.mkOption {
       type = lib.types.str;
-      default = "UTC";
+      default = lib.defaultTo "UTC" config.time.timeZone;
+      defaultText = lib.literalMD "The system time zone, or UTC if unset.";
       description = ''
-        Timezone used for logging messages and parsing `updateCron`.
-        Accepts any IANA Time Zone name.
+        Time zone used for log messages and the schedule in `updateCron`.
+        By default, this follows the system time zone set in `time.timeZone`,
+        using UTC if no system time zone is configured.
+        Accepts any IANA time zone name.
         Corresponds to the `TZ` environment variable.
       '';
       example = "Asia/Kathmandu";

From: =?utf-8?b?UmFwaGHDq2wgQy4=?= <raphcatarino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gitwatch: add message option
Date: Mon, 13 Oct 2025 14:16:42 +0000
Message-ID: <451681.patch.fbc5e78b9c1f@nixpkgs.nixlore.dev>
In-Reply-To: <451681@nixpkgs.nixlore.dev>
References: <451681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451681/commits/fbc5e78b9c1f67b36d4a5087449dc87430ce6100
X-GitHub-Login: Zareix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/gitwatch.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/gitwatch.nix b/nixos/modules/services/monitoring/gitwatch.nix
index 076114a6ef11..7ec5f40a7f36 100644
--- a/nixos/modules/services/monitoring/gitwatch.nix
+++ b/nixos/modules/services/monitoring/gitwatch.nix
@@ -21,6 +21,7 @@ let
         getvar = flag: var: optionalString (cfg."${var}" != null) "${flag} ${cfg."${var}"}";
         branch = getvar "-b" "branch";
         remote = getvar "-r" "remote";
+        message = getvar "-m" "message";
       in
       rec {
         inherit (cfg) enable;
@@ -37,7 +38,7 @@ let
           if [ -n "${cfg.remote}" ] && ! [ -d "${cfg.path}" ]; then
             git clone ${branch} "${cfg.remote}" "${cfg.path}"
           fi
-          gitwatch ${remote} ${branch} ${cfg.path}
+          gitwatch ${remote} ${message} ${branch} ${cfg.path}
         '';
         serviceConfig.User = cfg.user;
       }
@@ -56,6 +57,7 @@ in
         user = "user";
         path = "/home/user/watched-project";
         remote = "git@github.com:me/my-project.git";
+        message = "Auto-commit by gitwatch on %d";
       };
       disabled-repo = {
         enable = false;
@@ -84,6 +86,11 @@ in
             type = nullOr str;
             default = null;
           };
+          message = lib.mkOption {
+            description = "Optional text to use in as commit message; all occurrences of `%d` will be replaced by formatted date/time";
+            type = nullOr str;
+            default = null;
+          };
           branch = mkOption {
             description = "Optional branch in remote repository";
             type = nullOr str;

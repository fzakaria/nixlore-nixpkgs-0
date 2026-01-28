From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stevenblack: add `whitelistRegex` option
Date: Wed, 28 Jan 2026 08:21:31 +0000
Message-ID: <484658.patch.17d1b9abd375@nixpkgs.nixlore.dev>
In-Reply-To: <484658@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658/commits/17d1b9abd3755356484af9599025e401c3392a3f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/stevenblack.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
index c09a913bcdbe..bdb80cbc32b6 100644
--- a/nixos/modules/config/stevenblack.nix
+++ b/nixos/modules/config/stevenblack.nix
@@ -19,14 +19,17 @@ let
 
   filterHostsFile =
     hostsFile:
-    if cfg.whitelist == [ ] then
+    if cfg.whitelist == [ ] && cfg.whitelistRegex == [ ] then
       hostsFile
     else
       let
-        pattern = lib.escape [ "." "|" ] (lib.concatStringsSep "|" cfg.whitelist);
+        # the hostfile entries are in the form of "0.0.0.0 subdomain.domain.com"
+        escapedWhitelist = lib.map (w: "^\\S+\\s${lib.escape [ "." ] w}$") cfg.whitelist;
+        escapedWhitelistRegex = lib.map (r: "^\\S+\\s${lib.removePrefix "^" r}") cfg.whitelistRegex;
+        pattern = lib.concatStringsSep "|" (escapedWhitelist ++ escapedWhitelistRegex);
       in
       pkgs.runCommand "filtered-hosts" { } ''
-        sed '/${pattern}/d' ${hostsFile} > $out
+        sed -E '/${pattern}/d' ${hostsFile} > $out
       '';
 in
 {
@@ -48,6 +51,21 @@ in
       description = "Additional blocklist extensions.";
     };
 
+    whitelistRegex = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Domain regular expressions to exclude from blocking.
+
+        The regular expression must follows `sed`'s [ERE specs].
+
+        [ERE specs]: https://www.gnu.org/software/sed/manual/html_node/ERE-syntax.html
+      '';
+      example = lib.literalExpression ''
+        [ "^.*\\.donmai\\.us$" ]
+      '';
+    };
+
     whitelist = mkOption {
       # https://datatracker.ietf.org/doc/html/rfc1035
       type = types.listOf (types.strMatching "^[a-zA-Z0-9_-]+([.][a-zA-Z0-9_-]+)+$");

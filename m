From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nscd: use services.nscd.user as the glibc nscd server-user
Date: Sat, 21 Nov 2026 13:47:23 +0000
Message-ID: <591323.patch.17f435837a7f@nixpkgs.nixlore.dev>
In-Reply-To: <591323@nixpkgs.nixlore.dev>
References: <591323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591323/commits/17f435837a7fad9cf4bac6a48f6a4a8f062e66d8
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/system/nscd.conf | 2 --
 nixos/modules/services/system/nscd.nix  | 8 +++++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/nscd.conf b/nixos/modules/services/system/nscd.conf
index 722b883ba420..b43af4cd6b91 100644
--- a/nixos/modules/services/system/nscd.conf
+++ b/nixos/modules/services/system/nscd.conf
@@ -6,8 +6,6 @@
 # fallback to trying to handle the request by itself. Which won't work as glibc
 # is not aware of the path in which the nss modules live.  As a workaround, we
 # have `enable-cache yes` with an explicit ttl of 0
-server-user             nscd
-
 enable-cache            passwd          yes
 positive-time-to-live   passwd          0
 negative-time-to-live   passwd          0
diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index ad5ccbcd335a..afb001e717ec 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -57,7 +57,13 @@ in
 
       config = lib.mkOption {
         type = lib.types.lines;
-        default = builtins.readFile ./nscd.conf;
+        default = ''
+          server-user             ${cfg.user}
+        ''
+        + builtins.readFile ./nscd.conf;
+        defaultText = lib.literalExpression ''
+          "server-user ''${config.services.nscd.user}\n" + builtins.readFile ./nscd.conf
+        '';
         description = ''
           Configuration to use for Name Service Cache Daemon.
           Only used in case glibc-nscd is used.

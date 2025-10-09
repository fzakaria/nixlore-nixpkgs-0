From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/sssd: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:51 +0000
Message-ID: <450232.patch.e980bde5df32@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/e980bde5df327a8deb0bd722482bfbcd0131a808
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sssd.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 62c70ed4317c..83b0ed9d151c 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -172,7 +172,18 @@ in
             "CAP_SETUID"
           ];
           Restart = "on-abnormal";
-          StateDirectory = baseNameOf dataDir;
+          StateDirectory = [
+            (baseNameOf dataDir)
+            "${baseNameOf dataDir}/conf.d"
+            "sss/db"
+            "sss/gpo_cache"
+            "sss/mc"
+            "sss/pipes"
+            "sss/pipes/private"
+            "sss/pubconf"
+            "sss/pubconf/krb5.include.d"
+            "sss/secrets"
+          ];
           # We cannot use LoadCredential here because it's not available in ExecStartPre
           EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         };
@@ -181,7 +192,6 @@ in
           StartLimitBurst = 5;
         };
         preStart = ''
-          mkdir -p "${dataDir}/conf.d"
           [ -f ${settingsFile} ] && rm -f ${settingsFile}
           old_umask=$(umask)
           umask 0177
@@ -189,7 +199,6 @@ in
             -o ${settingsFile} \
             -i ${settingsFileUnsubstituted}
           umask $old_umask
-          mkdir -p /var/lib/sss/{pubconf,db,mc,pipes,gpo_cache,secrets} /var/lib/sss/pipes/private /var/lib/sss/pubconf/krb5.include.d
         '';
       };
 

From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/dovecot: only set sieve options when non-empty
Date: Mon, 09 Feb 2026 09:59:58 +0000
Message-ID: <488676.patch.2a26569c342b@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/2a26569c342b640dd435eca0986ce2df07030ab3
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 55bffa52872f..16c5e496cbf3 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -789,12 +789,12 @@ in
 
       pluginSettings = lib.mapAttrs (n: lib.mkDefault) (
         if versionAtLeast cfg.package.version "2.4" then
-          {
-            sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
-            sieve_extensions = concatStringsSep " " cfg.sieve.extensions;
-            sieve_global_extensions = concatStringsSep " " cfg.sieve.globalExtensions;
-            sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
-          }
+          (lib.concatMapAttrs (n: v: optionalAttrs (v != [ ]) { ${n} = concatStringsSep " " v; }) {
+            sieve_plugins = cfg.sieve.plugins;
+            sieve_extensions = cfg.sieve.extensions;
+            sieve_global_extensions = cfg.sieve.globalExtensions;
+          })
+          // (optionalAttrs (cfg.sieve.pipeBins != [ ]) { sieve_pipe_bin_dir = sievePipeBinScriptDirectory; })
           // sieveScriptSettings
           // imapSieveMailboxSettings
         else

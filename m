From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos/dovecot: support imapsieve for 2.4
Date: Mon, 09 Feb 2026 09:59:59 +0000
Message-ID: <488676.patch.6d6bf79009c0@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/6d6bf79009c0340d7b9b874fe76e9e0c410ba9e0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 56 +++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 16c5e496cbf3..d16278f8c2eb 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -32,6 +32,7 @@ let
     listToAttrs
     filter
     versionAtLeast
+    versionOlder
     ;
   inherit (lib.strings) match;
 
@@ -44,7 +45,7 @@ let
   sieveScriptSettings = mapAttrs' (
     to: _: nameValuePair "sieve_${to}" "${stateDir}/sieve/${to}"
   ) cfg.sieve.scripts;
-  imapSieveMailboxSettings = listToAttrs (
+  imapSieveMailboxSettings23 = listToAttrs (
     flatten (
       imap1 (
         idx: el:
@@ -90,7 +91,9 @@ let
     "sieve_pipe_bin_dir"
   ]
   ++ (builtins.attrNames sieveScriptSettings)
-  ++ (builtins.attrNames imapSieveMailboxSettings);
+  ++ lib.optionals (versionOlder cfg.package.version "2.4") (
+    builtins.attrNames imapSieveMailboxSettings23
+  );
 
   # The idea is to match everything that looks like `$term =`
   # but not `# $term something something`
@@ -205,6 +208,52 @@ let
           ${key} = ${value}
         '') cfg.pluginSettings)
 
+        (concatStringsSep "\n" (
+          imap1 (
+            idx: el:
+            let
+              before = ''
+                cause = ${concatStringsSep "," el.causes}
+                driver = file
+                path = ${stateDir}/imapsieve/before/${baseNameOf el.before}
+                type = before
+              '';
+              after = ''
+                cause = ${concatStringsSep "," el.causes}
+                driver = file
+                path = ${stateDir}/imapsieve/after/${baseNameOf el.after}
+                type = after
+              '';
+            in
+            ''
+              mailbox ${el.name} {
+                ${lib.optionalString (el.before != null) ''
+                  sieve_script script-${toString idx}-before {
+                    ${lib.optionalString (el.from == null) before}
+                  }
+                ''}
+                ${lib.optionalString (el.after != null) ''
+                  sieve_script script-${toString idx}-after {
+                    ${lib.optionalString (el.from == null) after}
+                  }
+                ''}
+              }
+              ${lib.optionalString (el.from != null) ''
+                ${lib.optionalString (el.before != null) ''
+                  sieve_script script-${toString idx}-before {
+                    ${before}
+                  }
+                ''}
+                ${lib.optionalString (el.after != null) ''
+                  sieve_script script-${toString idx}-after {
+                    ${after}
+                  }
+                ''}
+              ''}
+            ''
+          ) cfg.imapsieve.mailbox
+        ))
+
         cfg.extraConfig
       ]
     else
@@ -796,7 +845,6 @@ in
           })
           // (optionalAttrs (cfg.sieve.pipeBins != [ ]) { sieve_pipe_bin_dir = sievePipeBinScriptDirectory; })
           // sieveScriptSettings
-          // imapSieveMailboxSettings
         else
           {
             sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
@@ -805,7 +853,7 @@ in
             sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
           }
           // sieveScriptSettings
-          // imapSieveMailboxSettings
+          // imapSieveMailboxSettings23
       );
     };
 

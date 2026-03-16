From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/dovecot: define module defaults as options
Date: Mon, 16 Mar 2026 02:04:23 +0000
Message-ID: <500271.patch.8df2a9cbab64@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271/commits/8df2a9cbab64ed655a04dacceaeacbac022984f1
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 501 +++++++++++++++++++-----
 1 file changed, 406 insertions(+), 95 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index db183d26382d..9de696b3045b 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -92,27 +92,6 @@ let
     }) cfg.sieve.pipeBins
   );
 
-  allSieveSettings = mkMerge [
-    sieveScriptSettings
-    {
-      sieve_pipe_bin_dir =
-        mkIf (cfg.sieve.pipeBins != [ ]) # .
-          sievePipeBinScriptDirectory;
-    }
-    (mkIf isPre24 imapSieveMailboxSettings)
-    (mkIf isPre24 {
-      sieve_plugins =
-        mkIf (cfg.sieve.plugins != [ ]) # .
-          (concatStringsSep " " cfg.sieve.plugins);
-      sieve_extensions =
-        mkIf (cfg.sieve.extensions != [ ]) # .
-          (concatMapStringsSep " " (el: "+${el}") cfg.sieve.extensions);
-      sieve_global_extensions =
-        mkIf (cfg.sieve.globalExtensions != [ ]) # .
-          (concatMapStringsSep " " (el: "+${el}") cfg.sieve.globalExtensions);
-    })
-  ];
-
   yesOrNo = v: if v then "yes" else "no";
 
   toOption =
@@ -138,7 +117,7 @@ let
       # paths -> copy to store
       # derivations -> just use output path instead of looping over the attrs
       toOption indent n "${v}"
-    else if isAttrs v then
+    else if isAttrs v && v ? _section then
       let
         sectionType = v._section.type;
         sectionName = v._section.name;
@@ -156,6 +135,14 @@ let
         ++ (mapAttrsToList (formatKeyValue "${indent}  ") (removeAttrs v [ "_section" ]))
         ++ [ "${indent}}" ]
       )
+    else if isAttrs v then
+      concatStringsSep "\n" (
+        [
+          "${indent}${n} {"
+        ]
+        ++ (mapAttrsToList (formatKeyValue "${indent}  ") v)
+        ++ [ "${indent}}" ]
+      )
     else
       throw (traceSeq v "services.dovecot2.settings: unexpected type");
 
@@ -228,6 +215,12 @@ in
       [ "services" "dovecot2" "sieveScripts" ]
       [ "services" "dovecot2" "sieve" "scripts" ]
     )
+    (mkRemovedOptionModule [
+      "services"
+      "dovecot2"
+      "sieve"
+      "plugins"
+    ] "Set 'services.dovecot2.settings.plugin.sieve_plugins' instead.")
     (mkRenamedOptionModule
       [ "services" "dovecot2" "mailUser" ]
       [ "services" "dovecot2" "settings" "mail_uid" ]
@@ -281,6 +274,7 @@ in
             path
             bool
             int
+            listOf
             nonEmptyListOf
             nonEmptyStr
             nullOr
@@ -290,7 +284,8 @@ in
             ;
           inherit (lib.lists) last dropEnd;
 
-          section = submodule (
+          sectionBase =
+            fixed:
             { name, options, ... }:
             let
               # if the current name is a list (matches '[definition .*]') -> get
@@ -313,18 +308,30 @@ in
                     description = "Section type, mandatory for every section.";
                     type = nonEmptyStr;
                     default = typeDefault;
+
+                    readOnly = fixed;
+                    internal = fixed;
                   };
                   name = mkOption {
                     description = "Section name, comes after section type & is optional in some cases.";
                     type = nullOr nonEmptyStr;
                     default = nameDefault;
+
+                    readOnly = fixed;
+                    internal = fixed;
                   };
                 };
               };
 
               freeformType = attrsOf valueType;
-            }
-          );
+            };
+          section = submodule (sectionBase false);
+          fixedSectionWith =
+            extraModule:
+            submodule [
+              (sectionBase true)
+              extraModule
+            ];
 
           primitiveType = oneOf [
             int
@@ -344,8 +351,342 @@ in
             // {
               description = "Dovecot config value";
             };
+
+          booleanList = oneOf [
+            (attrsOf bool)
+            (listOf str)
+          ];
+
+          toplevel = submodule {
+            options = {
+              base_dir = mkOption {
+                default = baseDir;
+                description = ''
+                  The base directory in which Dovecot should store runtime data.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#base_dir>.
+                '';
+                type = path;
+              };
+
+              sendmail_path = mkOption {
+                default = "/run/wrappers/bin/sendmail";
+                description = ''
+                  The binary to use for sending email.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#sendmail_path>.
+                '';
+                type = path;
+              };
+
+              mail_plugin_dir = mkOption {
+                default = "/run/current-system/sw/lib/dovecot/modules";
+                description = ''
+                  The directory in which to search for Dovecot mail plugins.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#mail_plugin_dir>.
+                '';
+                type = path;
+              };
+
+              default_internal_user = mkOption {
+                default = "dovecot2";
+                description = ''
+                  Define the default internal user.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#default_internal_user>.
+                '';
+                type = str;
+              };
+
+              default_internal_group = mkOption {
+                default = "dovecot2";
+                description = ''
+                  Define the default internal group.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#default_internal_group>.
+                '';
+                type = str;
+              };
+
+              maildir_copy_with_hardlinks = mkOption {
+                default = true;
+                description = ''
+                  If enabled, copying of a message is done with hard links whenever possible.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#maildir_copy_with_hardlinks>.
+                '';
+                type = bool;
+              };
+
+              auth_mechanisms = mkOption {
+                default = [
+                  "plain"
+                  "login"
+                ];
+                description = ''
+                  Here you can supply a space-separated list of the authentication mechanisms you wish to use.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#auth_mechanisms>.
+                '';
+                type = booleanList;
+              };
+
+              "passdb pam" = mkOption {
+                default = null;
+                description = ''
+                  Configuration for the PAM password database.
+
+                  See <https://doc.dovecot.org/latest/core/config/auth/databases/pam.html>.
+                '';
+                type = nullOr (fixedSectionWith {
+                  options = {
+                    driver = mkOption {
+                      default = if isPre24 then "pam" else null;
+                      defaultText = literalExpression ''if isPre24 then "pam" else null'';
+                      description = ''
+                        The driver used for this password database.
+
+                        See <https://doc.dovecot.org/latest/core/summaries/settings.html#passdb_driver>.
+                      '';
+                      type = nullOr str;
+                    };
+
+                    args = mkOption {
+                      # set below in config
+                      default = null;
+                      defaultText = ''if isPre24 then [ "dovecot2" ] else null'';
+                      description = ''
+                        Arguments for the passdb backend.
+
+                        This option is exclusive to Dovecot 2.3.
+
+                        See <https://doc.dovecot.org/2.3/configuration_manual/authentication/password_databases_passdb/#passdb-setting>.
+                      '';
+                      type = nullOr (listOf str);
+                    };
+
+                    service_name = mkOption {
+                      default = if isPre24 then null else "dovecot2";
+                      defaultText = literalExpression ''if isPre24 then null else "dovecot2"'';
+                      description = ''
+                        The PAM service name to be used with the pam passdb.
+
+                        This option is exclusive to Dovecot 2.4.
+
+                        See <https://doc.dovecot.org/latest/core/summaries/settings.html#passdb_pam_service_name>.
+                      '';
+                      type = nullOr str;
+                    };
+
+                    failure_show_msg = mkOption {
+                      default = if isPre24 then null else cfg.showPAMFailure;
+                      defaultText = literalExpression "if isPre24 then null else config.services.dovecot2.showPAMFailure";
+                      description = ''
+                        Replace the default "Authentication failed" reply with PAM's failure.
+
+                        This option is exclusive to Dovecot 2.4.
+
+                        See <https://doc.dovecot.org/latest/core/summaries/settings.html#passdb_pam_failure_show_msg>.
+                      '';
+                      type = nullOr bool;
+                    };
+                  };
+                });
+              };
+
+              "userdb passwd" = mkOption {
+                default = null;
+                description = ''
+                  Configuration for the Passwd user database.
+
+                  See <https://doc.dovecot.org/latest/core/config/auth/databases/passwd.html>.
+                '';
+                type = nullOr (fixedSectionWith {
+                  options = {
+                    driver = mkOption {
+                      default = if isPre24 then "passwd" else null;
+                      defaultText = literalExpression ''if isPre24 then "passwd" else null'';
+                      description = ''
+                        The driver used for this user database.
+
+                        See <https://doc.dovecot.org/latest/core/summaries/settings.html#userdb_driver>.
+                      '';
+                      type = nullOr str;
+                    };
+                  };
+                });
+              };
+
+              # 2.3-only options
+
+              mail_location = mkOption {
+                default = if isPre24 then "maildir:/var/spool/mail/%u" else null;
+                defaultText = literalExpression ''
+                  if isPre24
+                  then "maildir:/var/spool/mail/%u"
+                  else null
+                '';
+                description = ''
+                  This setting indicates the location for users’ mailboxes.
+
+                  This option is exclusive to Dovecot 2.3.
+
+                  See <https://doc.dovecot.org/2.3/settings/core/#core_setting-mail_location>.
+                '';
+                type = nullOr str;
+              };
+
+              plugin = mkOption {
+                default = null;
+                description = "Plugin settings. This option is exclusive to Dovecot 2.3.";
+                type = nullOr (fixedSectionWith {
+                  options = {
+                    sieve_pipe_bin_dir = mkOption {
+                      default = null;
+                      description = ''
+                        Points to a directory where the plugin looks for programs (shell scripts) to execute directly and pipe messages to for the *vnd.dovecot.pipe* extension.
+
+                        This option is exclusive to Dovecot 2.3.
+
+                        See <https://doc.dovecot.org/2.3/configuration_manual/sieve/plugins/extprograms/#configuration>.
+                      '';
+                      type = nullOr path;
+                    };
+
+                    sieve_plugins = mkOption {
+                      default = null;
+                      description = ''
+                        List of Sieve plugins to load.
+
+                        This option is exclusive to Dovecot 2.3.
+
+                        See <https://doc.dovecot.org/2.3/settings/pigeonhole/#pigeonhole_setting-sieve_plugins>.
+                      '';
+                      type = nullOr (listOf str);
+                    };
+
+                    sieve_extensions = mkOption {
+                      default = null;
+                      description = ''
+                        The Sieve language extensions available to users.
+
+                        This option is exclusive to Dovecot 2.3.
+
+                        See <https://doc.dovecot.org/2.3/settings/pigeonhole/#pigeonhole_setting-sieve_extensions>.
+                      '';
+                      type = nullOr (listOf str);
+                    };
+
+                    sieve_global_extensions = mkOption {
+                      default = null;
+                      description = ''
+                        Which Sieve language extensions are **only** available in global scripts.
+
+                        This option is exclusive to Dovecot 2.3.
+
+                        See <https://doc.dovecot.org/2.3/settings/pigeonhole/#pigeonhole_setting-sieve_global_extensions>.
+                      '';
+                      type = nullOr (listOf str);
+                    };
+                  };
+                });
+              };
+
+              # 2.4-only options
+
+              mail_driver = mkOption {
+                default = if isPre24 then null else "maildir";
+                defaultText = literalExpression ''
+                  if isPre24
+                  then null
+                  else "maildir"
+                '';
+                description = ''
+                  One of the mailbox formats described at [Mailbox Formats](https://doc.dovecot.org/latest/core/config/mailbox_formats/overview.html#mailbox-formats).
+
+                  This option is exclusive to Dovecot 2.4.
+
+                  See <https://doc.dovecot.org/latest/core/config/mail_location.html#mail_driver>.
+                '';
+                type = nullOr str;
+              };
+
+              mail_path = mkOption {
+                default = if isPre24 then null else "/var/spool/mail/%{user}";
+                defaultText = literalExpression ''
+                  if isPre24
+                  then null
+                  else "/var/spool/mail/%{user}"
+                '';
+                description = ''
+                  Path to a directory where the mail is stored.
+
+                  This option is exclusive to Dovecot 2.4.
+
+                  See <https://doc.dovecot.org/latest/core/config/mail_location.html#mail_path>.
+                '';
+                type = nullOr str;
+              };
+
+              sieve_script_bin_path = mkOption {
+                default = if isPre24 then null else "/tmp/dovecot-%{user|username|lower}";
+                defaultText = literalExpression ''
+                  if isPre24
+                  then null
+                  else "/tmp/dovecot-%{user|username|lower}"
+                '';
+                description = ''
+                  Points to the directory where the compiled binaries for this script location are stored. This directory is created automatically if possible.
+
+                  This option is exclusive to Dovecot 2.4.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#sieve_script_bin_path>.
+                '';
+                type = nullOr str;
+              };
+
+              sieve_pipe_bin_dir = mkOption {
+                default = null;
+                description = ''
+                  Points to a directory where the plugin looks for programs (shell scripts) to execute directly and pipe messages to for the *vnd.dovecot.pipe* extension.
+
+                  This option is exclusive to Dovecot 2.4.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#sieve_plugins>.
+                '';
+                type = nullOr path;
+              };
+
+              sieve_plugins = mkOption {
+                default = null;
+                description = ''
+                  List of Sieve plugins to load.
+
+                  This option is exclusive to Dovecot 2.4.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#sieve_plugins>.
+                '';
+                type = nullOr booleanList;
+              };
+
+              sieve_global_extensions = mkOption {
+                default = null;
+                description = ''
+                  Which Sieve language extensions are **only** available in global scripts.
+
+                  This option is exclusive to Dovecot 2.4.
+
+                  See <https://doc.dovecot.org/latest/core/summaries/settings.html#sieve_global_extensions>.
+                '';
+                type = nullOr booleanList;
+              };
+            };
+
+            freeformType = attrsOf valueType;
+          };
         in
-        attrsOf valueType;
+        toplevel;
       description = ''
         Dovecot configuration, see <https://doc.dovecot.org/latest/core/summaries/settings.html#all-dovecot-settings>
         for all available options.
@@ -394,18 +735,6 @@ in
       };
     };
 
-    user = mkOption {
-      type = types.str;
-      default = "dovecot2";
-      description = "Dovecot user name.";
-    };
-
-    group = mkOption {
-      type = types.str;
-      default = "dovecot2";
-      description = "Dovecot group name.";
-    };
-
     mailPlugins =
       let
         plugins =
@@ -570,13 +899,6 @@ in
     };
 
     sieve = {
-      plugins = mkOption {
-        default = [ ];
-        example = [ "sieve_extprograms" ];
-        description = "Sieve plugins to load";
-        type = types.listOf types.str;
-      };
-
       extensions = mkOption {
         default = [ ];
         description = "Sieve extensions for use in user scripts";
@@ -619,48 +941,41 @@ in
     security.pam.services.dovecot2 = mkIf cfg.enablePAM { };
 
     services.dovecot2 = {
-      sieve.plugins = mkIf isPre24 (
-        optional (cfg.imapsieve.mailbox != [ ]) "sieve_imapsieve"
-        ++ optional (cfg.sieve.pipeBins != [ ]) "sieve_extprograms"
-      );
-
       sieve.globalExtensions = mkIf isPre24 (optional (cfg.sieve.pipeBins != [ ]) "vnd.dovecot.pipe");
 
       settings = mkMerge [
-        # options shared between 2.3 and 2.4
-        {
-          base_dir = mkDefault baseDir;
-          sendmail_path = mkDefault "/run/wrappers/bin/sendmail";
-          mail_plugin_dir = mkDefault "/run/current-system/sw/lib/dovecot/modules";
-
-          default_internal_user = mkDefault cfg.user;
-          default_internal_group = mkDefault cfg.group;
-
-          maildir_copy_with_hardlinks = mkDefault true;
-          pop3_uidl_format = if !isPre24 then mkDefault "%{uidvalidity}%{uid}" else mkDefault "%08Xv%08Xu";
-
-          auth_mechanisms = mkDefault "plain login";
-          "service auth" = {
-            user = "root";
-          };
-        }
         # these options differ quite a bit between 2.3 and 2.4, which is why they were split up here
         # for pre-2.4:
         (mkIf isPre24 {
-          mail_location = mkDefault "maildir:/var/spool/mail/%u";
-
-          passdb = mkIf cfg.enablePAM (mkDefault {
-            driver = "pam";
-            args = "${optionalString cfg.showPAMFailure "failure_show_msg=yes"} dovecot2";
-          });
+          "passdb pam" = mkIf cfg.enablePAM {
+            args = mkMerge (
+              optional cfg.showPAMFailure "failure_show_msg=yes" ++ singleton (lib.mkAfter [ "dovecot2" ])
+            );
+          };
 
-          userdb = mkIf cfg.enablePAM (mkDefault {
-            driver = "passwd";
-          });
+          "userdb passwd" = mkIf cfg.enablePAM { };
 
           mail_plugins = mkDefault "$mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}";
 
-          plugin = allSieveSettings;
+          plugin = mkMerge [
+            sieveScriptSettings
+            imapSieveMailboxSettings
+            {
+              sieve_plugins = mkMerge [
+                (mkIf (cfg.imapsieve.mailbox != [ ]) [ "sieve_imapsieve" ])
+                (mkIf (cfg.sieve.pipeBins != [ ]) [ "sieve_extprograms" ])
+              ];
+              sieve_pipe_bin_dir =
+                mkIf (cfg.sieve.pipeBins != [ ]) # .
+                  sievePipeBinScriptDirectory;
+              sieve_extensions =
+                mkIf (cfg.sieve.extensions != [ ]) # .
+                  (map (el: "+${el}") cfg.sieve.extensions);
+              sieve_global_extensions =
+                mkIf (cfg.sieve.globalExtensions != [ ]) # .
+                  (map (el: "+${el}") cfg.sieve.globalExtensions);
+            }
+          ];
         })
         (mkIf (isPre24 && cfg.mailPlugins.perProtocol != { } || cfg.mailPlugins.globally.enable != [ ]) (
           listToAttrs (
@@ -674,20 +989,8 @@ in
         ))
         # for 2.4:
         (mkIf (!isPre24) {
-          mail_driver = mkDefault "maildir";
-          mail_path = mkDefault "/var/spool/mail/%{user}";
-
-          sieve_script_bin_path = "/tmp/dovecot-%{user|username|lower}";
-
-          "passdb pam" = mkIf cfg.enablePAM (mkDefault {
-            driver = "pam";
-            service_name = "dovecot2";
-            failure_show_msg = mkIf cfg.showPAMFailure true;
-          });
-
-          "userdb passwd" = mkIf cfg.enablePAM (mkDefault {
-            driver = "passwd";
-          });
+          "passdb pam" = mkIf cfg.enablePAM { };
+          "userdb passwd" = mkIf cfg.enablePAM { };
 
           sieve_plugins = mkIf (cfg.sieve.pipeBins != [ ]) {
             "sieve_extprograms" = true;
@@ -696,8 +999,9 @@ in
           sieve_global_extensions = mkIf (cfg.sieve.pipeBins != [ ]) {
             "vnd.dovecot.pipe" = true;
           };
+
+          sieve_pipe_bin_dir = mkIf (cfg.sieve.pipeBins != [ ]) sievePipeBinScriptDirectory;
         })
-        (mkIf (!isPre24) allSieveSettings)
       ];
     };
 
@@ -708,11 +1012,11 @@ in
         group = "dovenull";
       };
     }
-    // optionalAttrs (cfg.user == "dovecot2") {
+    // optionalAttrs (cfg.settings.default_internal_user == "dovecot2") {
       dovecot2 = {
         uid = config.ids.uids.dovecot2;
         description = "Dovecot user";
-        group = cfg.group;
+        group = cfg.settings.default_internal_group;
       };
     }
     // optionalAttrs (cfg.settings.mail_uid or null != null && cfg.createMailUser) {
@@ -728,7 +1032,7 @@ in
     users.groups = {
       dovenull.gid = config.ids.gids.dovenull2;
     }
-    // optionalAttrs (cfg.group == "dovecot2") {
+    // optionalAttrs (cfg.settings.default_internal_group == "dovecot2") {
       dovecot2.gid = config.ids.gids.dovecot2;
     }
     // optionalAttrs (cfg.settings.mail_gid or null != null && cfg.createMailUser) {
@@ -885,6 +1189,13 @@ in
         assertion = isPre24 || cfg.imapsieve.mailbox == [ ];
         message = "since Dovecot 2.4, the `imapsieve.mailbox` option is no longer used in the NixOS module, please use the `settings` option instead.";
       }
+      {
+        assertion = isPre24 || cfg.sieve.scripts == { };
+        message = ''
+          services.dovecot2: Since Dovecot 2.4, the option 'services.dovecot2.sieve.scripts' is no longer valid, but it is set.
+           See <https://doc.dovecot.org/latest/core/plugins/sieve.html>.
+        '';
+      }
       {
         assertion = isPre24 || cfg.sieve.extensions == [ ];
         message = ''

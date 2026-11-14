From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: Avoid exiting early when encoding.xml is unchanged
Date: Sat, 14 Nov 2026 23:32:05 +0000
Message-ID: <588395.patch.30b6ccc439c0@nixpkgs.nixlore.dev>
In-Reply-To: <588395@nixpkgs.nixlore.dev>
References: <588395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588395/commits/30b6ccc439c0ecde2c1cde3a90310c7fe1bc5f82
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the "exit 0" when the encoding configuration is unchanged. It caused commands appended via lib.mkAfter to be skipped unless the configuration file changed in between.

This also makes debugging issues in the added code harder as automatic retries will cause the jellyfin unit to successfully start. As on the 1st retry the configuration file will be exactly the same and therefore the early exit 0 will skip over the rest of the code.

If one is extremely unlucky the jellyfin process then will modify the configuration file and the next time the service unit is attempted to be started again the 1st attempt will fail and the automatic retry succeed.
---
 nixos/modules/services/misc/jellyfin.nix | 48 +++++++++++-------------
 1 file changed, 22 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..825bb40e00f8 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -393,41 +393,37 @@ in
           ''
             configDir=${escapeShellArg cfg.configDir}
             encodingXml="$configDir/encoding.xml"
+            copyEncodingXml=true
+            if [[ -e $encodingXml ]]; then
+              # this intentionally removes trailing newlines
+              currentText="$(<"$encodingXml")"
+              configuredText="$(<${encodingXmlFile})"
+
+              if [[ $currentText == "$configuredText" ]]; then
+                copyEncodingXml=false
+              else
           ''
           + (
             if cfg.forceEncodingConfig then
               ''
-                if [[ -e $encodingXml ]]; then
-                  # this intentionally removes trailing newlines
-                  currentText="$(<"$encodingXml")"
-                  configuredText="$(<${encodingXmlFile})"
-                  if [[ $currentText == "$configuredText" ]]; then
-                    # don't need to do anything
-                    exit 0
-                  else
-                    encodingXmlBackup="$configDir/encoding.xml.backup-$(date -u +"%FT%H_%M_%SZ")"
-                    mv --update=none-fail -T "$encodingXml" "$encodingXmlBackup"
-                  fi
-                fi
-                cp --update=none-fail -T ${encodingXmlFile} "$encodingXml"
-                chmod u+w "$encodingXml"
+                encodingXmlBackup="$configDir/encoding.xml.backup-$(date -u +"%FT%H_%M_%SZ")"
+                mv --update=none-fail -T "$encodingXml" "$encodingXmlBackup"
               ''
             else
               ''
-                if [[ -e $encodingXml ]]; then
-                  # this intentionally removes trailing newlines
-                  currentText="$(<"$encodingXml")"
-                  configuredText="$(<${encodingXmlFile})"
-                  if [[ $currentText != "$configuredText" ]]; then
-                    echo "WARN: $encodingXml already exists and is different from the configured settings. transcoding options NOT applied." >&2
-                    echo "WARN: Set config.services.jellyfin.forceEncodingConfig = true to override." >&2
-                  fi
-                else
-                  cp --update=none-fail -T ${encodingXmlFile} "$encodingXml"
-                  chmod u+w "$encodingXml"
-                fi
+                echo "WARN: $encodingXml already exists and is different from the configured settings. transcoding options NOT applied." >&2
+                echo "WARN: Set config.services.jellyfin.forceEncodingConfig = true to override." >&2
               ''
           )
+          + ''
+              fi
+            fi
+
+            if [[ $copyEncodingXml == true ]]; then
+              cp --update=none-fail -T ${encodingXmlFile} "$encodingXml"
+              chmod u+w "$encodingXml"
+            fi
+          ''
         );
 
         # This is mostly follows: https://github.com/jellyfin/jellyfin/blob/master/fedora/jellyfin.service

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/plymouth: dedupe theme check
Date: Fri, 29 Aug 2025 23:03:12 +0000
Message-ID: <438418.patch.e9e0a0984f12@nixpkgs.nixlore.dev>
In-Reply-To: <438418@nixpkgs.nixlore.dev>
References: <438418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438418/commits/e9e0a0984f12a44238ed7e8f21ab6ac5107078fd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth.nix | 201 ++++++++++++-------------
 1 file changed, 100 insertions(+), 101 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 270f562459c9..3e93bf0433a7 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -67,6 +67,14 @@ let
     ${cfg.extraConfig}
   '';
 
+  checkIfThemeExists = ''
+    # Check if the actual requested theme is here
+    if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
+        echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
+        echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
+        exit 1
+    fi
+  '';
 in
 
 {
@@ -188,50 +196,42 @@ in
         "/etc/plymouth/logo.png".source = cfg.logo;
         "/etc/plymouth/plymouthd.defaults".source = "${plymouth}/share/plymouth/plymouthd.defaults";
         # Directories
-        "/etc/plymouth/plugins".source = pkgs.runCommand "plymouth-initrd-plugins" { } ''
-          # Check if the actual requested theme is here
-          if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
-              echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
-              echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
-              exit 1
-          fi
-
-          moduleName="$(sed -n 's,ModuleName *= *,,p' ${themesEnv}/share/plymouth/themes/${cfg.theme}/${cfg.theme}.plymouth)"
-
-          mkdir -p $out/renderers
-          # module might come from a theme
-          cp ${themesEnv}/lib/plymouth/*.so $out
-          cp ${plymouth}/lib/plymouth/renderers/*.so $out/renderers
-          # useless in the initrd, and adds several megabytes to the closure
-          rm $out/renderers/x11.so
-        '';
-        "/etc/plymouth/themes".source = pkgs.runCommand "plymouth-initrd-themes" { } ''
-          # Check if the actual requested theme is here
-          if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
-              echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
-              echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
-              exit 1
-          fi
-
-          mkdir -p $out/${cfg.theme}
-          cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
-          # Copy more themes if the theme depends on others
-          for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
-              if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
-                  if [[ ! -d "$out/$theme" ]]; then
-                    echo "Adding dependent theme: $theme"
-                    mkdir -p "$out/$theme"
-                    cp -r "${themesEnv}/share/plymouth/themes/$theme"/* "$out/$theme"
-                  fi
-              else
-                echo "Missing theme dependency: $theme"
-              fi
-          done
-          # Fixup references
-          for theme in $out/*/*.plymouth; do
-            sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out," "$theme"
-          done
-        '';
+        "/etc/plymouth/plugins".source = pkgs.runCommand "plymouth-initrd-plugins" { } (
+          checkIfThemeExists
+          + ''
+            moduleName="$(sed -n 's,ModuleName *= *,,p' ${themesEnv}/share/plymouth/themes/${cfg.theme}/${cfg.theme}.plymouth)"
+
+            mkdir -p $out/renderers
+            # module might come from a theme
+            cp ${themesEnv}/lib/plymouth/*.so $out
+            cp ${plymouth}/lib/plymouth/renderers/*.so $out/renderers
+            # useless in the initrd, and adds several megabytes to the closure
+            rm $out/renderers/x11.so
+          ''
+        );
+        "/etc/plymouth/themes".source = pkgs.runCommand "plymouth-initrd-themes" { } (
+          checkIfThemeExists
+          + ''
+            mkdir -p $out/${cfg.theme}
+            cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
+            # Copy more themes if the theme depends on others
+            for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
+                if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
+                    if [[ ! -d "$out/$theme" ]]; then
+                      echo "Adding dependent theme: $theme"
+                      mkdir -p "$out/$theme"
+                      cp -r "${themesEnv}/share/plymouth/themes/$theme"/* "$out/$theme"
+                    fi
+                else
+                  echo "Missing theme dependency: $theme"
+                fi
+            done
+            # Fixup references
+            for theme in $out/*/*.plymouth; do
+              sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out," "$theme"
+            done
+          ''
+        );
 
         # Fonts
         "/etc/plymouth/fonts".source = pkgs.runCommand "plymouth-initrd-fonts" { } ''
@@ -285,63 +285,62 @@ in
       '')
     ];
 
-    boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${plymouth}/bin/plymouth
-      copy_bin_and_libs ${plymouth}/bin/plymouthd
-
-      # Check if the actual requested theme is here
-      if [[ ! -d ${themesEnv}/share/plymouth/themes/${cfg.theme} ]]; then
-          echo "The requested theme: ${cfg.theme} is not provided by any of the packages in boot.plymouth.themePackages"
-          echo "The following themes exist: $(ls ${themesEnv}/share/plymouth/themes/)"
-          exit 1
-      fi
-
-      moduleName="$(sed -n 's,ModuleName *= *,,p' ${themesEnv}/share/plymouth/themes/${cfg.theme}/${cfg.theme}.plymouth)"
-
-      mkdir -p $out/lib/plymouth/renderers
-      # module might come from a theme
-      cp ${themesEnv}/lib/plymouth/*.so $out/lib/plymouth
-      cp ${plymouth}/lib/plymouth/renderers/*.so $out/lib/plymouth/renderers
-      # useless in the initrd, and adds several megabytes to the closure
-      rm $out/lib/plymouth/renderers/x11.so
-
-      mkdir -p $out/share/plymouth/themes
-      cp ${plymouth}/share/plymouth/plymouthd.defaults $out/share/plymouth
-
-      # Copy themes into working directory for patching
-      mkdir themes
-
-      # Use -L to copy the directories proper, not the symlinks to them.
-      # Copy all themes because they're not large assets, and bgrt depends on the ImageDir of
-      # the spinner theme.
-      cp -r -L ${themesEnv}/share/plymouth/themes/* themes
-
-      # Patch out any attempted references to the theme or plymouth's themes directory
-      chmod -R +w themes
-      find themes -type f | while read file
-      do
-        sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out/share/plymouth/themes,g" $file
-      done
-
-      # Install themes
-      cp -r themes/* $out/share/plymouth/themes
-
-      # Install logo
-      mkdir -p $out/etc/plymouth
-      cp -r -L ${themesEnv}/etc/plymouth $out/etc
-
-      # Setup font
-      mkdir -p $out/share/fonts
-      cp ${cfg.font} $out/share/fonts
-      mkdir -p $out/etc/fonts
-      cat > $out/etc/fonts/fonts.conf <<EOF
-      <?xml version="1.0"?>
-      <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
-      <fontconfig>
-          <dir>$out/share/fonts</dir>
-      </fontconfig>
-      EOF
-    '';
+    boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (
+      ''
+        copy_bin_and_libs ${plymouth}/bin/plymouth
+        copy_bin_and_libs ${plymouth}/bin/plymouthd
+
+      ''
+      + checkIfThemeExists
+      + ''
+
+        moduleName="$(sed -n 's,ModuleName *= *,,p' ${themesEnv}/share/plymouth/themes/${cfg.theme}/${cfg.theme}.plymouth)"
+
+        mkdir -p $out/lib/plymouth/renderers
+        # module might come from a theme
+        cp ${themesEnv}/lib/plymouth/*.so $out/lib/plymouth
+        cp ${plymouth}/lib/plymouth/renderers/*.so $out/lib/plymouth/renderers
+        # useless in the initrd, and adds several megabytes to the closure
+        rm $out/lib/plymouth/renderers/x11.so
+
+        mkdir -p $out/share/plymouth/themes
+        cp ${plymouth}/share/plymouth/plymouthd.defaults $out/share/plymouth
+
+        # Copy themes into working directory for patching
+        mkdir themes
+
+        # Use -L to copy the directories proper, not the symlinks to them.
+        # Copy all themes because they're not large assets, and bgrt depends on the ImageDir of
+        # the spinner theme.
+        cp -r -L ${themesEnv}/share/plymouth/themes/* themes
+
+        # Patch out any attempted references to the theme or plymouth's themes directory
+        chmod -R +w themes
+        find themes -type f | while read file
+        do
+          sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out/share/plymouth/themes,g" $file
+        done
+
+        # Install themes
+        cp -r themes/* $out/share/plymouth/themes
+
+        # Install logo
+        mkdir -p $out/etc/plymouth
+        cp -r -L ${themesEnv}/etc/plymouth $out/etc
+
+        # Setup font
+        mkdir -p $out/share/fonts
+        cp ${cfg.font} $out/share/fonts
+        mkdir -p $out/etc/fonts
+        cat > $out/etc/fonts/fonts.conf <<EOF
+        <?xml version="1.0"?>
+        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+        <fontconfig>
+            <dir>$out/share/fonts</dir>
+        </fontconfig>
+        EOF
+      ''
+    );
 
     boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
       $out/bin/plymouthd --help >/dev/null

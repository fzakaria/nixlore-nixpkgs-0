From: "0xda157" <da157@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeAutostartItem: use extendMkDerivation
Date: Thu, 23 Jul 2026 18:19:53 +0000
Message-ID: <544951.patch.1c9298e4d9f8@nixpkgs.nixlore.dev>
In-Reply-To: <544951@nixpkgs.nixlore.dev>
References: <544951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544951/commits/1c9298e4d9f8a1ee3c7b1ffc1e208d392a9c8833
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../make-startupitem/default.nix              | 94 +++++++++++--------
 1 file changed, 56 insertions(+), 38 deletions(-)

diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
index b1294a43a0f8..a1595b83c559 100644
--- a/pkgs/build-support/make-startupitem/default.nix
+++ b/pkgs/build-support/make-startupitem/default.nix
@@ -1,47 +1,65 @@
-# given a package with a $name.desktop file, makes a copy
-# as autostart item.
-
 { stdenv, lib }:
-{
-  name, # name of the desktop file (without .desktop)
-  package, # package where the desktop file resides in
-  srcPrefix ? "", # additional prefix that the desktop file may have in the 'package'
-  after ? null,
-  condition ? null,
-  phase ? "2",
-  prependExtraArgs ? [ ],
-  appendExtraArgs ? [ ],
-}:
 
+# given a package with a $name.desktop file, makes a copy
+# as autostart item.
+#
 # the builder requires that
 #   $package/share/applications/$name.desktop
 # exists as file.
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "package"
+    "srcPrefix"
+    "after"
+    "condition"
+    "phase"
+    "prependExtraArgs"
+    "appendExtraArgs"
+  ];
+
+  inheritFunctionArgs = false;
 
-stdenv.mkDerivation {
-  name = "autostart-${name}";
-  priority = 5;
+  extendDrvArgs =
+    finalAttrs:
+    {
+      name, # name of the desktop file (without .desktop)
+      package, # package where the desktop file resides in
+      srcPrefix ? "", # additional prefix that the desktop file may have in the 'package'
+      after ? null,
+      condition ? null,
+      phase ? "2",
+      prependExtraArgs ? [ ],
+      appendExtraArgs ? [ ],
+      propagatedBuildInputs ? [ ],
+    }:
+    {
+      name = "autostart-${name}";
+      priority = 5;
 
-  buildCommand =
-    let
-      escapeArgs = args: lib.escapeRegex (lib.escapeShellArgs args);
-      prependArgs = lib.optionalString (prependExtraArgs != [ ]) "${escapeArgs prependExtraArgs} ";
-      appendArgs = lib.optionalString (appendExtraArgs != [ ]) " ${escapeArgs appendExtraArgs}";
-    in
-    ''
-      mkdir -p $out/etc/xdg/autostart
-      target=${name}.desktop
-      cp ${package}/share/applications/${srcPrefix}${name}.desktop $target
-      ${lib.optionalString (prependExtraArgs != [ ] || appendExtraArgs != [ ]) ''
-        sed -i -r "s/^(Exec=)([^ \n]*) *(.*)/\1\2 ${prependArgs}\3${appendArgs}/" $target
-      ''}
-      chmod +rw $target
-      echo "X-KDE-autostart-phase=${phase}" >> $target
-      ${lib.optionalString (after != null) ''echo "${after}" >> $target''}
-      ${lib.optionalString (condition != null) ''echo "${condition}" >> $target''}
-      cp $target $out/etc/xdg/autostart
-    '';
+      buildCommand =
+        let
+          escapeArgs = args: lib.escapeRegex (lib.escapeShellArgs args);
+          prependArgs = lib.optionalString (prependExtraArgs != [ ]) "${escapeArgs prependExtraArgs} ";
+          appendArgs = lib.optionalString (appendExtraArgs != [ ]) " ${escapeArgs appendExtraArgs}";
+        in
+        ''
+          mkdir -p $out/etc/xdg/autostart
+          target=${name}.desktop
+          cp ${package}/share/applications/${srcPrefix}${name}.desktop $target
+          ${lib.optionalString (prependExtraArgs != [ ] || appendExtraArgs != [ ]) ''
+            sed -i -r "s/^(Exec=)([^ \n]*) *(.*)/\1\2 ${prependArgs}\3${appendArgs}/" $target
+          ''}
+          chmod +rw $target
+          echo "X-KDE-autostart-phase=${phase}" >> $target
+          ${lib.optionalString (after != null) ''echo "${after}" >> $target''}
+          ${lib.optionalString (condition != null) ''echo "${condition}" >> $target''}
+          cp $target $out/etc/xdg/autostart
+        '';
 
-  # this will automatically put 'package' in the environment when you
-  # put its startup item in there.
-  propagatedBuildInputs = [ package ];
+      # this will automatically put 'package' in the environment when you
+      # put its startup item in there.
+      propagatedBuildInputs = [ package ] ++ propagatedBuildInputs;
+    };
 }

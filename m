From: =?utf-8?q?Martins_Zari=C5=86=C5=A1?= <hello@zarins.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cupsd: hide desktop entry if webInterface is disabled
Date: Tue, 14 Apr 2026 14:51:20 +0000
Message-ID: <509993.patch.bd3c472891b4@nixpkgs.nixlore.dev>
In-Reply-To: <509993@nixpkgs.nixlore.dev>
References: <509993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509993/commits/bd3c472891b48c2ebd0ec57246fb01f5a01bbf54
X-GitHub-Login: zarins-zip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 33 ++++++++++++++++++-----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index d98642621477..3e98db7b9e43 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -40,6 +40,18 @@ let
         fi
       '';
 
+  hiddenDesktopEntry =
+    pkgs.runCommand "cups-hidden-desktop-entry"
+      {
+        preferLocalBuild = true;
+      }
+      ''
+        install -D -m 644 \
+          ${cups.out}/share/applications/cups.desktop \
+          $out/share/applications/cups.desktop
+        echo 'Hidden=true' >> $out/share/applications/cups.desktop
+      '';
+
   # Here we can enable additional backends, filters, etc. that are not
   # part of CUPS itself, e.g. the SMB backend is part of Samba.  Since
   # we can't update ${cups.out}/lib/cups itself, we create a symlink tree
@@ -373,13 +385,20 @@ in
       groups.lpadmin = { };
     };
 
-    # We need xdg-open (part of xdg-utils) for the desktop-file to proper open the users default-browser when opening "Manage Printing"
-    # https://github.com/NixOS/nixpkgs/pull/237994#issuecomment-1597510969
-    environment.systemPackages = [
-      cups.out
-      xdg-utils
-    ]
-    ++ optional polkitEnabled cups-pk-helper;
+    environment.systemPackages =
+      (
+        if cfg.webInterface then
+          [
+            # We need xdg-open (part of xdg-utils) for the desktop-file to proper open the users default-browser when opening "Manage Printing"
+            xdg-utils
+          ]
+        else
+          [
+            hiddenDesktopEntry
+          ]
+      )
+      ++ [ cups.out ]
+      ++ optional polkitEnabled cups-pk-helper;
     environment.etc.cups.source = "/var/lib/cups";
 
     services.dbus.packages = [ cups.out ] ++ optional polkitEnabled cups-pk-helper;

From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.gtk: remove duplicate darwin flag
Date: Tue, 24 Nov 2026 11:08:02 +0000
Message-ID: <592520.patch.88ced867bb72@nixpkgs.nixlore.dev>
In-Reply-To: <592520@nixpkgs.nixlore.dev>
References: <592520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592520/commits/88ced867bb72959f2b73b7e4534b24b2219b154c
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix        |  2 +-
 .../haskell-modules/configuration-nix.nix           | 13 ++++---------
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 40f9dfd7631b..eb4d8da34062 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -41,7 +41,7 @@ self: super:
     # gtk/gtk3 needs to be told on Darwin to use the Quartz
     # rather than X11 backend (see eg https://github.com/gtk2hs/gtk2hs/issues/249).
     gtk3 = appendConfigureFlag "-f have-quartz-gtk" super.gtk3;
-    gtk = appendConfigureFlag "-f have-quartz-gtk" super.gtk;
+    gtk = appendConfigureFlag "-fhave-quartz-gtk" super.gtk;
 
     # issues finding libcharset.h without libiconv in buildInputs on darwin.
     with-utf8 = addExtraLibrary pkgs.libiconv super.with-utf8;
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index cf78d59e32e2..2cca2e6fa8e7 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -450,15 +450,10 @@ builtins.intersectAttrs super {
     addPkgconfigDepend pkgs.glib (addBuildTool self.buildHaskellPackages.gtk2hs-buildtools super.glib)
   );
   gtk3 = disableHardening [ "fortify" ] (super.gtk3.override { inherit (pkgs) gtk3; });
-  gtk = lib.pipe super.gtk (
-    [
-      (disableHardening [ "fortify" ])
-      (addBuildTool self.buildHaskellPackages.gtk2hs-buildtools)
-    ]
-    ++ (
-      if pkgs.stdenv.hostPlatform.isDarwin then [ (appendConfigureFlag "-fhave-quartz-gtk") ] else [ ]
-    )
-  );
+  gtk = lib.pipe super.gtk [
+    (disableHardening [ "fortify" ])
+    (addBuildTool self.buildHaskellPackages.gtk2hs-buildtools)
+  ];
   gtksourceview2 = addPkgconfigDepend pkgs.gtk2 super.gtksourceview2;
   gtk-traymanager = addPkgconfigDepend pkgs.gtk3 super.gtk-traymanager;
 

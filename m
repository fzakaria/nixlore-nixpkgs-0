From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kate: split KWrite into a separate output
Date: Fri, 17 Jul 2026 17:54:55 +0000
Message-ID: <543007.patch.8296857d7244@nixpkgs.nixlore.dev>
In-Reply-To: <543007@nixpkgs.nixlore.dev>
References: <543007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543007/commits/8296857d7244171d5b0c894a8e9c4d7e6c745ade
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/desktop-managers/plasma6.nix     |  1 +
 pkgs/kde/default.nix                          | 11 ++++++++++
 pkgs/kde/gear/kate/default.nix                | 21 +++++++++++++++++++
 4 files changed, 35 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 50cec08d2e68..7461f273cc37 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -65,6 +65,8 @@
   Deployments running the server and worker in the same network namespace must also set at least the worker
   `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
 
+- `kdePackages.kate` no longer installs KWrite. KWrite is now available separately as `kdePackages.kwrite`.
+
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index f6106d3e83fe..3f84ce8b0ede 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -159,6 +159,7 @@ in
           gwenview
           okular
           kate
+          kwrite
           ktexteditor # provides elevated actions for kate
           khelpcenter
           dolphin
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 217405da9e33..aee8fbad8f7d 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -65,6 +65,17 @@ let
         # Alias to match metadata
         kquickimageeditor = self.kquickimageedit;
 
+        kwrite = lib.extendDerivation true {
+          pname = "kwrite";
+          name = "kwrite-${self.kate.version}";
+          meta = self.kate.meta // {
+            description = "Text Editor";
+            homepage = "https://apps.kde.org/kwrite/";
+            mainProgram = "kwrite";
+            outputsToInstall = [ "kwrite" ];
+          };
+        } self.kate.kwrite;
+
         selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
 
         alpaka = self.callPackage ./misc/alpaka { };
diff --git a/pkgs/kde/gear/kate/default.nix b/pkgs/kde/gear/kate/default.nix
index 622787ac3877..634bde714b50 100644
--- a/pkgs/kde/gear/kate/default.nix
+++ b/pkgs/kde/gear/kate/default.nix
@@ -1,4 +1,25 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kate";
+
+  outputs = [
+    "out"
+    "kwrite"
+    "dev"
+    "devtools"
+  ];
+
+  postInstall = ''
+    moveToOutput bin/kwrite "$kwrite"
+    moveToOutput share/applications/org.kde.kwrite.desktop "$kwrite"
+    moveToOutput share/metainfo/org.kde.kwrite.appdata.xml "$kwrite"
+    moveToOutput "share/icons/hicolor/*/apps/kwrite.*" "$kwrite"
+  '';
+
+  # Keep KWrite documentation out of the Kate output
+  postFixup = ''
+    moveToOutput "share/doc/HTML/*/kwrite" "$kwrite"
+  '';
+
+  meta.mainProgram = "kate";
 }

From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_bottles-unwrapped:_64.1_=E2=88=92>_65.4?=
Date: Tue, 04 Aug 2026 19:33:08 +0000
Message-ID: <549270.patch.79a2ba281557@nixpkgs.nixlore.dev>
In-Reply-To: <549270@nixpkgs.nixlore.dev>
References: <549270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549270/commits/79a2ba281557bf83e10fbe829dbd06926ad9011f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix   |  6 ++++--
 .../remove-flatpak-check.patch                  | 17 ++++++++++-------
 pkgs/by-name/bo/bottles/package.nix             |  1 +
 3 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 65e998ba9d05..2e94cf617ffd 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -28,19 +28,20 @@
   vulkan-tools,
   vmtouch,
   libportal,
+  libportal-gtk4,
   nix-update-script,
   removeWarningPopup ? false,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "64.1";
+  version = "65.4";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-RwH2XLY9PmyDvIYu3Wr2qL89ErJBfC58i0jHLLNnKJQ=";
+    hash = "sha256-59Duh4E1kMShhk/iH/SBhpmFfUjYzRClNuWqoDSbTeM=";
   };
 
   patches = [
@@ -75,6 +76,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gtksourceview5
     libadwaita
     libportal
+    libportal-gtk4
   ];
 
   propagatedBuildInputs =
diff --git a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
index 402336305afa..b33d6d670255 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
+++ b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
@@ -52,16 +52,19 @@ index f897953c..393572ed 100644
              show_chooser()
  
 diff --git a/bottles/frontend/views/bottle_preferences.py b/bottles/frontend/views/bottle_preferences.py
-index 1e0090f8..983097f2 100644
+index 2bc2235e..34db4dbd 100644
 --- a/bottles/frontend/views/bottle_preferences.py
 +++ b/bottles/frontend/views/bottle_preferences.py
-@@ -148,7 +148,7 @@ class PreferencesView(Adw.PreferencesPage):
-         self.queue = details.queue
-         self.details = details
+@@ -173,9 +173,6 @@ class PreferencesView(Adw.PreferencesPage):
+                 )
+             )
  
--        if not gamemode_available or not Xdp.Portal.running_under_sandbox():
-+        if not gamemode_available:
-             return
+-        if not Xdp.Portal.running_under_sandbox():
+-            return
+-
+         _not_available = _("This feature is unavailable on your system.")
+         _flatpak_not_available = _("{} To add this feature, please run").format(
+             _not_available
  
          _not_available = _("This feature is unavailable on your system.")
 diff --git a/bottles/frontend/views/list.py b/bottles/frontend/views/list.py
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 914cc4beb877..d6901f6c6d60 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -21,6 +21,7 @@ let
         # This only allows to enable the toggle, vkBasalt won't work if not installed with environment.systemPackages (or nix-env)
         # See https://github.com/bottlesdevs/Bottles/issues/2401
         vkbasalt
+        lsfg-vk
       ]
       ++ extraPkgs pkgs;
 

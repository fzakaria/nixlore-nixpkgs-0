From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-wide: mark packages using the AUR for src as insecure
Date: Tue, 04 Aug 2026 15:14:32 +0000
Message-ID: <549179.patch.61b89f4d38d9@nixpkgs.nixlore.dev>
In-Reply-To: <549179@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179/commits/61b89f4d38d91173b003396d4d8288deb5cebd0d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urxvt-vtwheel and wemeet have sources directly fetched from the AUR.
The AUR has been compromised numerous times over the last months and as such there is a high risk of
malware accidentally being included with these packages on future updates. As such these have been
marked as insecure.

With gtkimageview it is unclear if the sources also come from the AUR, it is not a normal package
listed in the package repository, only a package in the AUR, yet its sources are fetched from
sources.archlinux.org. Since its unclear, it has also been marked insecure.
---
 .../rxvt-unicode-plugins/urxvt-vtwheel/default.nix               | 1 +
 pkgs/by-name/gt/gtkimageview/package.nix                         | 1 +
 pkgs/by-name/we/wemeet/package.nix                               | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
index 5942037f861a..910a268781c3 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
     description = "Pass mouse wheel commands to secondary screens (screen, less, nano, etc)";
     homepage = "https://aur.archlinux.org/packages/urxvt-vtwheel";
     license = lib.licenses.mit;
+    knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];
     maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
diff --git a/pkgs/by-name/gt/gtkimageview/package.nix b/pkgs/by-name/gt/gtkimageview/package.nix
index 192f4422ab84..6172e178566a 100644
--- a/pkgs/by-name/gt/gtkimageview/package.nix
+++ b/pkgs/by-name/gt/gtkimageview/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       interpolation; GIF animation support.
     '';
 
+    knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];
     license = lib.licenses.lgpl2Plus;
 
     maintainers = [ ];
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 227c72f898e9..8582423bfb3a 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -132,6 +132,7 @@ let
     '';
 
     meta.license = lib.licenses.unfree;
+    meta.knownVulnerabilities = [ "using a package soure from a compromised upstream (AUR)" ];
   };
 
   # Fix for Wayland crash when XSetInputFocus is called

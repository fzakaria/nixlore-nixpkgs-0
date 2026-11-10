From: "Gavin McCullagh" <gmccullagh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe: add wrapGAppsHook3
Date: Tue, 10 Nov 2026 05:14:34 +0000
Message-ID: <585916.patch.c8e357d61e02@nixpkgs.nixlore.dev>
In-Reply-To: <585916@nixpkgs.nixlore.dev>
References: <585916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585916/commits/c8e357d61e0282e50bcaa943033caad7d396d728
X-GitHub-Login: gavinmcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it pwsafe can't find GTK 3's GSettings schemas and aborts when
it opens a file chooser ("Settings schema 'org.gtk.Settings.FileChooser'
is not installed").

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pw/pwsafe/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 5c1898dc097e..ba5db44ac7f1 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -7,6 +7,7 @@
   zip,
   gettext,
   perl,
+  wrapGAppsHook3,
   wxwidgets_3_2,
   libxext,
   libxi,
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     perl
     pkg-config
+    wrapGAppsHook3
     wxwidgets_3_2
     zip
   ];

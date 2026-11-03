From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibm-plex: don't install macOS metadata as fonts
Date: Tue, 03 Nov 2026 16:09:53 +0000
Message-ID: <582734.patch.f5f20f72b439@nixpkgs.nixlore.dev>
In-Reply-To: <582734@nixpkgs.nixlore.dev>
References: <582734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582734/commits/f5f20f72b439e6b81c23a8cdbee5ad748dab1fa4
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plex-mono-variable zip carries a __MACOSX folder, so ._*.ttf
AppleDouble files ended up in share/fonts, and fontdb warned that they
are malformed fonts.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ib/ibm-plex/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 638b964e02bc..54d73d83ee7e 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -37,8 +37,11 @@ let
       #
       # Additionally, fonts with webfonts include complete and split forms.
       # Default to the complete forms.
+      #
+      # Some zips, e.g. "ibm-plex-mono-variable", also carry macOS metadata in
+      # __MACOSX, whose ._*.ttf files would otherwise be installed as fonts.
       preInstall = ''
-        find . -type d \( -name unhinted -or -name split \) -exec rm -rf {} +
+        find . -type d \( -name unhinted -or -name split -or -name __MACOSX \) -exec rm -rf {} +
       '';
 
       meta = meta // {

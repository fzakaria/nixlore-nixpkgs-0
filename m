From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gnome-common: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:06:41 +0000
Message-ID: <598338.patch.c73fa226646a@nixpkgs.nixlore.dev>
In-Reply-To: <598338@nixpkgs.nixlore.dev>
References: <598338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598338/commits/c73fa226646accaaefa9bba6c233885f624fda27
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-common/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-common/package.nix b/pkgs/by-name/gn/gnome-common/package.nix
index d236eefc72c6..4a1e8b158fa6 100644
--- a/pkgs/by-name/gn/gnome-common/package.nix
+++ b/pkgs/by-name/gn/gnome-common/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   which,
   gnome,
   autoconf,
@@ -21,6 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = gnome.updateScript { packageName = "gnome-common"; };
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of gnome-autogen.sh
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   propagatedBuildInputs = [
     which
     autoconf

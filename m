From: "Frank Lanitz" <fl@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: 5.10.3 -> 5.10.4
Date: Sun, 06 Dec 2026 10:54:52 +0000
Message-ID: <598276.patch.b8615c0e1f0c@nixpkgs.nixlore.dev>
In-Reply-To: <598276@nixpkgs.nixlore.dev>
References: <598276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598276/commits/b8615c0e1f0c8ebbf80197d838f129db27e98b1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces also a patchset to fix a compiling error

(cherry picked from commit 86c7bec065ffdf5249f78d30bb4c2d309ccfe3df)
---
 pkgs/by-name/ho/homebank/format-security.patch | 13 +++++++++++++
 pkgs/by-name/ho/homebank/package.nix           |  6 ++++--
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ho/homebank/format-security.patch

diff --git a/pkgs/by-name/ho/homebank/format-security.patch b/pkgs/by-name/ho/homebank/format-security.patch
new file mode 100644
index 000000000000..080ab0af442f
--- /dev/null
+++ b/pkgs/by-name/ho/homebank/format-security.patch
@@ -0,0 +1,13 @@
+Fix -Werror=format-security: non-literal format string
+
+--- a/src/ui-dialogs.c
++++ b/src/ui-dialogs.c
+@@ -808,7 +808,7 @@
+ 			GTK_MESSAGE_WARNING,
+ 			//GTK_MESSAGE_INFO,
+ 			GTK_BUTTONS_NONE,
+-			msgtitle
++			"%s", msgtitle
+ 		);
+ 
+ 		g_free(msgtitle);
diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index 0bf01566143f..406266b84e96 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -13,12 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "homebank";
-  version = "5.10.3";
+  version = "5.10.4";
   src = fetchurl {
     url = "https://www.gethomebank.org/public/sources/homebank-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lZe08w/6cf7+SWE/q70VE3JashGF/zJ3Fs72J0mZIn0=";
+    hash = "sha256-+AchMTKOfB1sozb4CeJl5IPG1tIfNlS8UgcA0n3q4tg=";
   };
 
+  patches = [ ./format-security.patch ];
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3

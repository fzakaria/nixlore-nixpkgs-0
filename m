From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: 0.22.0 -> 0.22.1
Date: Wed, 02 Dec 2026 09:45:42 +0000
Message-ID: <596522.patch.250902eb48f4@nixpkgs.nixlore.dev>
In-Reply-To: <596522@nixpkgs.nixlore.dev>
References: <596522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596522/commits/250902eb48f478afa0609c796d8806892a829705
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.sr.ht/~rjarry/aerc/tree/0.22.1/item/CHANGELOG.md
(cherry picked from commit a40d025ea07406625ffd4fb789d3184ca84b1584)
---
 pkgs/by-name/ae/aerc/package.nix           | 11 ++++--
 pkgs/by-name/ae/aerc/runtime-libexec.patch | 42 +++++++++++-----------
 2 files changed, 29 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index f49bc07e6dac..cdd4bb53f855 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -17,7 +17,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "aerc";
-  version = "0.22.0";
+  version = "0.22.1";
 
   __structuredAttrs = true;
 
@@ -25,11 +25,11 @@ buildGoModule (finalAttrs: {
     owner = "~rjarry";
     repo = "aerc";
     rev = finalAttrs.version;
-    hash = "sha256-JeIhZvUPrvWdeTae558jbn0reQuDAxNl29ziGcB+7ts=";
+    hash = "sha256-/biYDsy+I4ZMJrp0oFveuiQKNle5Fx+45eM4RwQBM2o=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-iGVRh4AFR1y6mtv7I89ar26PxGxfnEGdtaiTzI7cSnw=";
+  vendorHash = "sha256-I+7yU5u7vtQWypYi1ENLhDRh9QRX+k7gN9w89zxG3gA=";
 
   nativeBuildInputs = [
     scdoc
@@ -80,6 +80,11 @@ buildGoModule (finalAttrs: {
       }
   '';
 
+  # Tests use the FSEvents API on macOS, which the darwin sandbox blocks by default
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.FSEvents"))
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
diff --git a/pkgs/by-name/ae/aerc/runtime-libexec.patch b/pkgs/by-name/ae/aerc/runtime-libexec.patch
index 684c0c26e8ea..468a8b8e9c9b 100644
--- a/pkgs/by-name/ae/aerc/runtime-libexec.patch
+++ b/pkgs/by-name/ae/aerc/runtime-libexec.patch
@@ -1,8 +1,8 @@
 diff --git a/config/aerc.conf b/config/aerc.conf
-index fbc1f3ba..9eea2b81 100644
+index d253cdc6a0..518f12eb2e 100644
 --- a/config/aerc.conf
 +++ b/config/aerc.conf
-@@ -301,8 +301,7 @@
+@@ -325,8 +325,7 @@ [ui]
  #
  #   ${XDG_CONFIG_HOME:-~/.config}/aerc/stylesets
  #   ${XDG_DATA_HOME:-~/.local/share}/aerc/stylesets
@@ -10,9 +10,9 @@ index fbc1f3ba..9eea2b81 100644
 -#   /usr/share/aerc/stylesets
 +#   @out@/share/aerc/stylesets
  #
+ # Default: (empty)
  #stylesets-dirs=
- 
-@@ -741,8 +740,8 @@
+@@ -768,8 +767,8 @@ [filters]
  #   ${XDG_DATA_HOME:-~/.local/share}/aerc/filters
  #   $PREFIX/libexec/aerc/filters
  #   $PREFIX/share/aerc/filters
@@ -23,7 +23,7 @@ index fbc1f3ba..9eea2b81 100644
  #
  # If you want to run a program in your default $PATH which has the same name
  # as a builtin filter (e.g. /usr/bin/colorize), use its absolute path.
-@@ -845,8 +844,7 @@ text/html=! html
+@@ -882,8 +881,7 @@ [templates]
  #
  #   ${XDG_CONFIG_HOME:-~/.config}/aerc/templates
  #   ${XDG_DATA_HOME:-~/.local/share}/aerc/templates
@@ -31,13 +31,13 @@ index fbc1f3ba..9eea2b81 100644
 -#   /usr/share/aerc/templates
 +#   @out@/share/aerc/templates
  #
+ # Default: (empty)
  #template-dirs=
- 
-diff --git a/config/config.go b/config/config.go
-index 14c4b233..9f305ffd 100644
---- a/config/config.go
-+++ b/config/config.go
-@@ -46,10 +46,8 @@ func buildDefaultDirs() []string {
+diff --git a/config/paths.go b/config/paths.go
+index 1d9b00cad3..96ffb63018 100644
+--- a/config/paths.go
++++ b/config/paths.go
+@@ -42,10 +42,8 @@ func buildDefaultDirs() []string {
  	}
  
  	// Add fixed fallback locations
@@ -51,10 +51,10 @@ index 14c4b233..9f305ffd 100644
  	return defaultDirs
  }
 diff --git a/doc/aerc-config.5.scd b/doc/aerc-config.5.scd
-index 1e3daaa9..cd118be0 100644
+index d63040ee69..ecebd8bb4e 100644
 --- a/doc/aerc-config.5.scd
 +++ b/doc/aerc-config.5.scd
-@@ -13,7 +13,7 @@ _aerc_, which defaults to _~/.config/aerc_. Alternate files can be specified via
+@@ -13,7 +13,7 @@ command line arguments, see *aerc*(1).
  command line arguments, see *aerc*(1).
  
  Examples of these config files are typically included with your installation of
@@ -63,7 +63,7 @@ index 1e3daaa9..cd118be0 100644
  
  Each file uses the ini format, and consists of sections with keys and values.
  A line beginning with _#_ is considered a comment and ignored, as are empty
-@@ -386,8 +386,7 @@ These options are configured in the *[ui]* section of _aerc.conf_.
+@@ -440,8 +440,7 @@ These options are configured in the *[ui]* section of _aerc.conf_.
  	```
  	${XDG_CONFIG_HOME:-~/.config}/aerc/stylesets
  	${XDG_DATA_HOME:-~/.local/share}/aerc/stylesets
@@ -73,7 +73,7 @@ index 1e3daaa9..cd118be0 100644
  	```
  
  *styleset-name* = _<string>_
-@@ -1019,7 +1018,7 @@ will be set to the terminal TTY. The filter is expected to implement its own
+@@ -1173,7 +1172,7 @@ paging.
  paging.
  
  aerc ships with some default filters installed in the libexec directory (usually
@@ -82,7 +82,7 @@ index 1e3daaa9..cd118be0 100644
  that aerc does not have alone.
  
  The filter commands are invoked with _sh -c command_. The following folders are
-@@ -1031,8 +1030,8 @@ ${XDG_CONFIG_HOME:-~/.config}/aerc/filters
+@@ -1185,8 +1184,8 @@ ${XDG_DATA_HOME:-~/.local/share}/aerc/filters
  ${XDG_DATA_HOME:-~/.local/share}/aerc/filters
  $PREFIX/libexec/aerc/filters
  $PREFIX/share/aerc/filters
@@ -93,7 +93,7 @@ index 1e3daaa9..cd118be0 100644
  ```
  
  If you want to run a program in your default *$PATH* which has the same
-@@ -1370,7 +1369,7 @@ of the template name. The available symbols and functions are described in
+@@ -1540,7 +1539,7 @@ of the template name. The available symbols and functions are described in
  *aerc-templates*(7).
  
  aerc ships with some default templates installed in the share directory (usually
@@ -102,7 +102,7 @@ index 1e3daaa9..cd118be0 100644
  
  These options are configured in the *[templates]* section of _aerc.conf_.
  
-@@ -1382,8 +1381,7 @@ These options are configured in the *[templates]* section of _aerc.conf_.
+@@ -1552,8 +1551,7 @@ These options are configured in the *[templates]* section of _aerc.conf_.
  	```
  	${XDG_CONFIG_HOME:-~/.config}/aerc/templates
  	${XDG_DATA_HOME:-~/.local/share}/aerc/templates
@@ -113,10 +113,10 @@ index 1e3daaa9..cd118be0 100644
  
  *new-message* = _<template_name>_
 diff --git a/doc/aerc-templates.7.scd b/doc/aerc-templates.7.scd
-index a6deb584..4f91869c 100644
+index 943d23ff25..f574906d87 100644
 --- a/doc/aerc-templates.7.scd
 +++ b/doc/aerc-templates.7.scd
-@@ -398,7 +398,7 @@ aerc provides the following additional functions:
+@@ -440,7 +440,7 @@ aerc provides the following additional functions:
  	Attaches a file to the message being composed.
  
  	```
@@ -125,7 +125,7 @@ index a6deb584..4f91869c 100644
  	```
  
  *exec*
-@@ -581,7 +581,7 @@ aerc provides the following additional functions:
+@@ -623,7 +623,7 @@ aerc provides the following additional functions:
  
  	```
  	{{if eq .OriginalMIMEType "text/html"}}

From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pastebinit: 1.6.2 -> 1.8.0
Date: Fri, 03 Jul 2026 07:22:17 +0000
Message-ID: <538048.patch.3f1fda31fc86@nixpkgs.nixlore.dev>
In-Reply-To: <538048@nixpkgs.nixlore.dev>
References: <538048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538048/commits/3f1fda31fc865a5ea3aa76abdc7baeff7e04629a
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested. Needed to switch the default implementation as the default
doesn't work (https://github.com/pastebinit/pastebinit/issues/16).
---
 pkgs/by-name/pa/pastebinit/package.nix        |  6 +++--
 .../pa/pastebinit/switch-default.patch        | 22 +++++++++++++++++++
 pkgs/by-name/pa/pastebinit/use-drv-etc.patch  | 20 ++++++++---------
 3 files changed, 36 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/pa/pastebinit/switch-default.patch

diff --git a/pkgs/by-name/pa/pastebinit/package.nix b/pkgs/by-name/pa/pastebinit/package.nix
index 75c908817b33..7ebc03854636 100644
--- a/pkgs/by-name/pa/pastebinit/package.nix
+++ b/pkgs/by-name/pa/pastebinit/package.nix
@@ -9,18 +9,20 @@
   callPackage,
 }:
 stdenv.mkDerivation rec {
-  version = "1.6.2";
+  version = "1.8.0";
   pname = "pastebinit";
 
   src = fetchFromGitHub {
     owner = "pastebinit";
     repo = "pastebinit";
     rev = version;
-    hash = "sha256-vuAWkHlQM6QTWarThpSbY0qrxzej0GvLU0jT2JOS/qc=";
+    hash = "sha256-+2vcpLueYUMrOJvSPo7Uxk3PWHR2MB0z1YtGeqJMsSM=";
   };
 
   patches = [
     ./use-drv-etc.patch
+    # https://github.com/pastebinit/pastebinit/pull/19
+    ./switch-default.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pa/pastebinit/switch-default.patch b/pkgs/by-name/pa/pastebinit/switch-default.patch
new file mode 100644
index 000000000000..ec7f34f6cf07
--- /dev/null
+++ b/pkgs/by-name/pa/pastebinit/switch-default.patch
@@ -0,0 +1,22 @@
+commit c293318b5102225cba39adf8fc166b762c5ad564
+Author: Arnout Engelen <arnout@bzzt.net>
+Date:   Tue Oct 20 12:30:32 2026 +0100
+
+    switch default from dpa.st to paste.opendev.org
+    
+    Since dpa.st currently doesn't work
+    https://github.com/pastebinit/pastebinit/issues/16
+
+diff --git a/pastebinit b/pastebinit
+index 90575d8..2cebeb7 100755
+--- a/pastebinit
++++ b/pastebinit
+@@ -42,7 +42,7 @@ except ImportError:
+ version = "1.8.0"
+ 
+ # Set the default pastebin
+-defaultPB = "bpa.st"
++defaultPB = "paste.opendev.org"
+ 
+ # Now try to override it with a distributor pastebin
+ try:
diff --git a/pkgs/by-name/pa/pastebinit/use-drv-etc.patch b/pkgs/by-name/pa/pastebinit/use-drv-etc.patch
index 6ccd7897ddf2..14c3d4c489c3 100644
--- a/pkgs/by-name/pa/pastebinit/use-drv-etc.patch
+++ b/pkgs/by-name/pa/pastebinit/use-drv-etc.patch
@@ -1,13 +1,13 @@
 diff --git a/pastebinit b/pastebinit
-index 4e5f9ce..fe06bd3 100755
+index 90575d8..3d1d6d0 100755
 --- a/pastebinit
 +++ b/pastebinit
-@@ -91,7 +91,7 @@ try:
-         # Files found later override files found earlier.
-         pastebind = {}
-         confdirs = []
--        for confdir in ['/usr/share', '/usr/local/share'] \
-+        for confdir in ['@etc@', '/usr/share', '/usr/local/share'] \
-                 + list(reversed(os.environ.get('XDG_DATA_DIRS', '').split(':'))) \
-                 + list(reversed(os.environ.get('XDG_CONFIG_DIRS', '').split(':'))) \
-                 + ['/etc', '/usr/local/etc',
+@@ -76,7 +76,7 @@ def preloadPastebins():
+     # Files found later override files found earlier.
+     pastebind = {}
+     confdirs = []
+-    for confdir in ['/usr/share', '/usr/local/share'] \
++    for confdir in ['@etc@', '/usr/share', '/usr/local/share'] \
+             + list(reversed(os.environ.get('XDG_DATA_DIRS', '').split(':'))) \
+             + list(reversed(os.environ.get('XDG_CONFIG_DIRS', '').split(':'))) \
+             + ['/etc', '/usr/local/etc',

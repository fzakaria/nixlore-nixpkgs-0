From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nerd-font-patcher: 3.4.0 -> 3.5.0
Date: Sun, 16 Aug 2026 18:39:02 +0000
Message-ID: <553401.patch.81b50b181d15@nixpkgs.nixlore.dev>
In-Reply-To: <553401@nixpkgs.nixlore.dev>
References: <553401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553401/commits/81b50b181d15ade58196d9f86af70310f6088247
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ryanoasis/nerd-fonts/compare/v3.4.0...v3.5.0
---
 pkgs/by-name/ne/nerd-font-patcher/package.nix |  6 +++---
 .../ne/nerd-font-patcher/use-nix-paths.patch  | 19 ++++++++++++++-----
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/nerd-font-patcher/package.nix b/pkgs/by-name/ne/nerd-font-patcher/package.nix
index c1577807bcce..189f8c8ab001 100644
--- a/pkgs/by-name/ne/nerd-font-patcher/package.nix
+++ b/pkgs/by-name/ne/nerd-font-patcher/package.nix
@@ -6,11 +6,11 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nerd-font-patcher";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchzip {
     url = "https://github.com/ryanoasis/nerd-fonts/releases/download/v${finalAttrs.version}/FontPatcher.zip";
-    sha256 = "sha256-koZj0Tn1HtvvSbQGTc3RbXQdUU4qJwgClOVq1RXW6aM=";
+    hash = "sha256-Z3KpaSoJpZx3D07K5EtHBXDl4pyHxnTIg/AuXrzTWWA=";
     stripRoot = false;
   };
 
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mkdir -p $out/bin $out/share $out/lib
     install -Dm755 font-patcher $out/bin/nerd-font-patcher
     cp -ra src/glyphs $out/share/
-    cp -ra bin/scripts/name_parser $out/lib/
+    cp -ra bin/scripts/{braille,name_parser} $out/lib/
   '';
 
   meta = {
diff --git a/pkgs/by-name/ne/nerd-font-patcher/use-nix-paths.patch b/pkgs/by-name/ne/nerd-font-patcher/use-nix-paths.patch
index 02fb78916a9b..b09876a62854 100644
--- a/pkgs/by-name/ne/nerd-font-patcher/use-nix-paths.patch
+++ b/pkgs/by-name/ne/nerd-font-patcher/use-nix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/font-patcher b/font-patcher
-index c48039f2c..e776adfbc 100755
+index 99ae4f1..42e3d9a 100755
 --- a/font-patcher
 +++ b/font-patcher
-@@ -38,7 +38,7 @@ except ImportError:
+@@ -39,7 +39,7 @@ except ImportError:
          )
      )
  
@@ -11,12 +11,21 @@ index c48039f2c..e776adfbc 100755
  try:
      from FontnameParser import FontnameParser
      from FontnameTools import FontnameTools
-@@ -2075,7 +2075,7 @@ def setup_arguments():
-     expert_group.add_argument('--configfile',                              dest='configfile',       default=False, type=str,            help='Specify a file path for configuration file (see sample: src/config.sample.cfg)')
+@@ -47,7 +47,7 @@ try:
+ except ImportError:
+     FontnameParserOK = False
+ 
+-sys.path.insert(0, os.path.join(os.path.abspath(os.path.dirname(sys.argv[0])), 'bin', 'scripts', 'braille'))
++sys.path.insert(0, os.path.join(os.path.abspath(os.path.dirname(sys.argv[0])), '..', 'lib', 'braille'))
+ try:
+     from Braille import get_braille_font
+     BrailleGenerator = True
+@@ -2241,7 +2241,7 @@ def setup_arguments():
      expert_group.add_argument('--custom',                                  dest='custom',           default=False, type=str,            help='Specify a custom symbol font, all glyphs will be copied; absolute path suggested')
      expert_group.add_argument('--dry',                                     dest='dry_run',          default=False, action='store_true', help='Do neither patch nor store the font, to check naming')
+     expert_group.add_argument('--experimental',                            dest='experimental',     default=[], action='extend', nargs=1, help='Enable experimental/unstable feature, get hints with "?" or "help"')
 -    expert_group.add_argument('--glyphdir',                                dest='glyphdir',         default=__dir__ + "/src/glyphs/", type=str, help='Path to glyphs to be used for patching')
 +    expert_group.add_argument('--glyphdir',                                dest='glyphdir',         default=__dir__ + "/../share/glyphs/", type=str, help='Path to glyphs to be used for patching')
-     expert_group.add_argument('--has-no-italic',                           dest='noitalic',         default=False, action='store_true', help='Font family does not have Italic (but Oblique), to help create correct RIBBI set')
+     expert_group.add_argument('--has-no-italic',                           dest='noitalic',         default=False, action='store_true', help='Font family does not have Italic (but Oblique/Slanted), to help create correct RIBBI set')
      expert_group.add_argument('--metrics',                                 dest='metrics',          default=None, choices=get_metrics_names(), help='Select vertical metrics source (for problematic cases)')
      expert_group.add_argument('--name',                                    dest='force_name',       default=None, type=str,             help='Specify naming source (\'full\', \'postscript\', \'filename\', or concrete free name-string)')

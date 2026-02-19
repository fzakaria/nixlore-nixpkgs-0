From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [wip] emacs update bundle
Date: Thu, 19 Feb 2026 09:48:35 +0000
Message-ID: <492029.patch.93923f4055e0@nixpkgs.nixlore.dev>
In-Reply-To: <492029@nixpkgs.nixlore.dev>
References: <492029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492029/commits/93923f4055e0e84eb1a810d58a1ffe9d6db1a02e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/bulk-generate-local.nix    |  68 ++++++++++
 .../elisp-packages/bulk-generate-local.py     | 124 ++++++++++++++++++
 2 files changed, 192 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.py

diff --git a/pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.nix b/pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.nix
new file mode 100644
index 000000000000..16f26e8058a0
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.nix
@@ -0,0 +1,68 @@
+let
+  pkgs = import ../../../../.. { };
+
+  emacs2nix-source = pkgs.fetchFromGitHub {
+    owner = "nix-community";
+    repo = "emacs2nix";
+    rev = "9458961fc433a6c4cd91e7763f0aa1ef15f7b4aa";
+    hash = "sha256-NJVKrYSF/22hrUJNJ3/znbcfHi/FtTePQ8Xzfp2eKAk=";
+    fetchSubmodules = true;
+  };
+
+  emacsEnv = pkgs.emacs.pkgs.withPackages (
+    epkgs:
+    let
+
+      promise = epkgs.melpaBuild {
+        pname = "promise";
+        version = "0-unstable-2019-06-07";
+
+        src = pkgs.fetchFromGitHub {
+          owner = "bendlas";
+          repo = "emacs-promise";
+          rev = "4da97087c5babbd8429b5ce62a8323b9b03c6022";
+          hash = "sha256-XsvPsA/lUzPWyJAdJg9XtD/vLDtk7guG7p+8ZOQ8Nno=";
+        };
+
+        packageRequires = [ epkgs.async ];
+      };
+
+      semaphore = epkgs.melpaBuild {
+        pname = "semaphore";
+        version = "0-unstable-2019-06-07";
+
+        src = pkgs.fetchFromGitHub {
+          owner = "webnf";
+          repo = "semaphore.el";
+          rev = "93802cb093073bc6a6ccd797328dafffcef248e0";
+          hash = "sha256-o6B5oaGGxwQOCoTIXrQre4veT6Mwqw7I2LqMesT17iY=";
+        };
+
+        packageRequires = [ promise ];
+      };
+
+    in
+    [
+      promise
+      semaphore
+    ]
+  );
+
+in
+pkgs.mkShell {
+  packages = [
+    emacsEnv
+    pkgs.bash
+    pkgs.git
+    pkgs.nix
+    pkgs.nix-prefetch-git
+    pkgs.nix-prefetch-hg
+    pkgs.nixfmt
+    pkgs.python
+  ];
+
+  shellHook = ''
+    export EMACS2NIX=${emacs2nix-source}
+    export PATH=$PATH:${emacs2nix-source}
+  '';
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.py b/pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.py
new file mode 100644
index 000000000000..68bfef948bc3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/bulk-generate-local.py
@@ -0,0 +1,124 @@
+#!/usr/bin/env nix-shell
+#! nix-shell ./emacs-update-bundle.nix -i python3
+
+import argparse
+import contextlib
+import dataclasses
+import datetime
+import logging
+import os
+import pathlib
+import subprocess
+
+# Merge all update-* scripts in one huge Python one!
+
+emacs2nix = os.getenv("EMACS2NIX")
+
+@dataclasses.dataclass
+class HereDirectory:
+    path = pathlib.Path('.').resolve()
+
+@dataclasses.dataclass
+class ElispGenerator:
+    elisp_package_sets = {
+        'elpa': {
+            'generate': ['elpa-packages.sh',
+                         '--names', f'{emacs2nix}/names.nix',
+                         '-o', 'elpa-generated.nix'],
+            'fmt': ['nixfmt', 'elpa-generated.nix'],
+        },
+        'elpa-devel': {
+            'generate': ['elpa-devel-packages.sh', 
+                         '--names', f'{emacs2nix}/names.nix', 
+                         '-o', 'elpa-devel-generated.nix'],
+            'fmt': ['nixfmt', 'elpa-devel-generated.nix'],
+        },
+        'nongnu': {
+            'generate': ['nongnu-packages.sh', 
+                         '--names', f'{emacs2nix}/names.nix', 
+                         '-o', 'nongnu-generated.nix'],
+            'fmt': ['nixfmt', 'nongnu-generated.nix'],
+        },
+        'nongnu-devel': {
+            'generate': ['nongnu-devel-packages.sh', 
+                         '--names', f'{emacs2nix}/names.nix', 
+                         '-o', 'nongnu-devel-generated.nix'],
+            'fmt': ['nixfmt', 'nongnu-devel-generated.nix'],
+        },
+        'melpa': {
+            'generate': ['emacs', '--fg-daemon=updater', '--quick',
+                         '-l', f'{heredir}/update-melpa.el',
+                         '-f', 'run-updater'],
+            'fmt': ['true'],
+        },
+        'dummy': {
+            'generate': ['echo', 'DUMMY-UPDATE'],
+            'fmt': ['echo', 'DUMMY-ECHO'],
+        }
+    }
+
+    def generate(self, package_set, logger):
+        result = subprocess.run(self.elisp_package_sets[pkgset]['generate'],
+                                capture_output=True, text=True)
+
+    def fmt(self, package_set, logger):
+        result = subprocess.run(self.elisp_package_sets[pkgset]['update'],
+                                capture_output=True, text=True)
+# end ElispGenerator
+
+def main(elisp_generator, here_directory, argument_parser):
+
+    args = argument_parser.parse_args()
+    
+    match args.loglevel.lower():
+        case 'debug':
+            loglevel = logging.DEBUG
+        case 'info':
+            loglevel = logging.INFO
+        case _:
+            loglevel = logging.INFO
+
+    pass
+
+def get_argument_parser():
+    '''Returns a getopt-style parser for command-line arguments.'''
+    parser = argparse.ArgumentParser(
+        description = 'Generate Elisp package sets locally via nix-community/emacs2nix scripts.',
+    )
+    parser.add_argument(
+        '--packagesets',
+        help = f'Package set to be generated. Accepted values: all, any of f{", ".join(list(elisp_package_sets.keys()))}',
+        nargs='?',
+        default = 'all'
+    )
+    parser.add_argument(
+        '--loglevel',
+        help = 'Level of noisiness of logging messages. Values currently supported: INFO (default), DEBUG.',
+        default = 'InFo'
+    )
+
+    return parser
+
+def get_logger (loglevel):
+    '''Returns a basic logging facility to emit messages over console (stdout).'''
+    logger = logging.getLogger('update-from-overlay')
+    logger.setLevel(logging.DEBUG) # Set the lowest level here, to not clobber
+                                   # the one from argument
+
+    console_formatter = logging.Formatter(fmt='%(asctime)s - %(levelname)s - %(funcName)s - %(message)s',
+                                          datefmt='[%Y-%m-%d %H:%M:%S]')
+
+    console_handler = logging.StreamHandler(stream = sys.stdout)
+    console_handler.setLevel(loglevel)
+    console_handler.setFormatter(console_formatter)
+
+    logger.addHandler(console_handler)
+
+    return logger
+
+if __name__ == '__main__':
+    here_directory = HereDirectory()
+    argument_parser = get_argument_parser()
+    with contextlib.chdir(here_directory.path):
+        main(here_directory = here_directory,
+             argument_parser = argument_parser)

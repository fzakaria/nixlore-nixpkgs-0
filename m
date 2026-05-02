From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] flanker: init at 0.9.11
Date: Sat, 02 May 2026 16:41:31 +0000
Message-ID: <515907.patch.0d56ad16a700@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/0d56ad16a700bfbf789e07e886e8dae30365bd7b
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/flanker/default.nix        | 72 +++++++++++++++++++
 .../flanker/qualify-parsetab-imports.patch    | 42 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 116 insertions(+)
 create mode 100644 pkgs/development/python-modules/flanker/default.nix
 create mode 100644 pkgs/development/python-modules/flanker/qualify-parsetab-imports.patch

diff --git a/pkgs/development/python-modules/flanker/default.nix b/pkgs/development/python-modules/flanker/default.nix
new file mode 100644
index 000000000000..88c2be010e79
--- /dev/null
+++ b/pkgs/development/python-modules/flanker/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  attrs,
+  chardet,
+  cryptography,
+  idna,
+  ply,
+  regex,
+  six,
+  standard-imghdr,
+  tld,
+  webob,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flanker";
+  version = "0.9.11";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mailgun";
+    repo = "flanker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ThmfHgl8LbgDRUINen4JvOo6f7n5VJ+ULjaENCvfZvg=";
+  };
+
+  patches = [
+    ./qualify-parsetab-imports.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    attrs
+    chardet
+    cryptography
+    idna
+    ply
+    regex
+    six
+    standard-imghdr
+    tld
+    webob
+  ];
+
+  # Flanker's tests rely heavily on `nose` which is deprecated and removed from Nixpkgs.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "flanker"
+    "flanker.addresslib.address"
+  ];
+
+  meta = {
+    description = "Mailgun Parsing Tools for email addresses and MIME";
+    longDescription = ''
+      Flanker is an open source parsing library written in Python by the Mailgun Team.
+      Flanker currently consists of an address parsing library as well as a MIME parsing library.
+    '';
+    homepage = "https://github.com/mailgun/flanker";
+    changelog = "https://github.com/mailgun/flanker/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/development/python-modules/flanker/qualify-parsetab-imports.patch b/pkgs/development/python-modules/flanker/qualify-parsetab-imports.patch
new file mode 100644
index 000000000000..c15a1eb5785e
--- /dev/null
+++ b/pkgs/development/python-modules/flanker/qualify-parsetab-imports.patch
@@ -0,0 +1,42 @@
+diff --git a/flanker/addresslib/_parser/parser.py b/flanker/addresslib/_parser/parser.py
+index 8ce759f..8cedf27 100644
+--- a/flanker/addresslib/_parser/parser.py
++++ b/flanker/addresslib/_parser/parser.py
+@@ -158,31 +158,31 @@ def p_error(p):
+ # Build the parsers
+ log.debug('building mailbox parser')
+ mailbox_parser = yacc.yacc(start='mailbox',
+                            errorlog=log,
+-                           tabmodule='mailbox_parsetab',
++                           tabmodule='flanker.addresslib._parser.mailbox_parsetab',
+                            debug=False)
+ 
+ log.debug('building addr_spec parser')
+ addr_spec_parser = yacc.yacc(start='addr_spec',
+                              errorlog=log,
+-                             tabmodule='addr_spec_parsetab',
++                             tabmodule='flanker.addresslib._parser.addr_spec_parsetab',
+                              debug=False)
+ 
+ log.debug('building url parser')
+ url_parser = yacc.yacc(start='url',
+                        errorlog=log,
+-                       tabmodule='url_parsetab',
++                       tabmodule='flanker.addresslib._parser.url_parsetab',
+                        debug=False)
+ 
+ log.debug('building mailbox_or_url parser')
+ mailbox_or_url_parser = yacc.yacc(start='mailbox_or_url',
+                                   errorlog=log,
+-                                  tabmodule='mailbox_or_url_parsetab',
++                                  tabmodule='flanker.addresslib._parser.mailbox_or_url_parsetab',
+                                   debug=False)
+ 
+ log.debug('building mailbox_or_url_list parser')
+ mailbox_or_url_list_parser = yacc.yacc(start='mailbox_or_url_list',
+                                        errorlog=log,
+-                                       tabmodule='mailbox_or_url_list_parsetab',
++                                       tabmodule='flanker.addresslib._parser.mailbox_or_url_list_parsetab',
+                                        debug=False)
+ 
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60535a2f47e1..86d0041b3fef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6218,6 +6218,8 @@ self: super: with self; {
 
   flammkuchen = callPackage ../development/python-modules/flammkuchen { };
 
+  flanker = callPackage ../development/python-modules/flanker { };
+
   flare-capa = callPackage ../development/python-modules/flare-capa { };
 
   flasgger = callPackage ../development/python-modules/flasgger { };

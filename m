From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] python3Packages.encutils: fix chardet6 compat
Date: Thu, 02 Jul 2026 11:07:02 +0000
Message-ID: <537770.patch.343f8dbe8902@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/343f8dbe89021d89e8b28519394629c2d82f2d34
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chardet can return None, don't return it and fallback instead.
---
 .../encutils/chardet6-compat.patch            | 79 +++++++++++++++++++
 .../python-modules/encutils/default.nix       |  3 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/encutils/chardet6-compat.patch

diff --git a/pkgs/development/python-modules/encutils/chardet6-compat.patch b/pkgs/development/python-modules/encutils/chardet6-compat.patch
new file mode 100644
index 000000000000..11730056e5c9
--- /dev/null
+++ b/pkgs/development/python-modules/encutils/chardet6-compat.patch
@@ -0,0 +1,79 @@
+diff --git a/encutils/__init__.py b/encutils/__init__.py
+index 02922be..8a85574 100644
+--- a/encutils/__init__.py
++++ b/encutils/__init__.py
+@@ -442,7 +442,7 @@ def tryEncodings(text, log=None):  # noqa: C901
+ 
+         encoding = chardet.detect(text)["encoding"]
+ 
+-    except ImportError:
++    except (ImportError, AttributeError):
+         msg = 'Using simplified encoding detection, you might want to install chardet.'
+         if log:
+             log.warn(msg)
+encutils-1.0.0 on  main [!] is 📦 v1.0.0 via 🐍 v3.13.13 
+❯ hx encutils/__init__.py
+encutils-1.0.0 on  main [!] is 📦 v1.0.0 via 🐍 v3.13.13 took 59s 
+❯ git diff
+diff --git a/encutils/__init__.py b/encutils/__init__.py
+index 02922be..100e06e 100644
+--- a/encutils/__init__.py
++++ b/encutils/__init__.py
+@@ -441,6 +441,8 @@ def tryEncodings(text, log=None):  # noqa: C901
+         import chardet
+ 
+         encoding = chardet.detect(text)["encoding"]
++        if encoding is not None:
++            return encoding
+ 
+     except ImportError:
+         msg = 'Using simplified encoding detection, you might want to install chardet.'
+@@ -449,27 +451,27 @@ def tryEncodings(text, log=None):  # noqa: C901
+         else:
+             print(msg)
+ 
+-        encodings = (
+-            'ascii',
+-            'iso-8859-1',
+-            # 'windows-1252', # test later
+-            'utf-8',
+-        )
+-        encoding = None
+-        for e in encodings:
+-            try:
+-                text.decode(e)
+-            except UnicodeDecodeError:
+-                pass
+-            else:
+-                if 'iso-8859-1' == e:
+-                    try:
+-                        if '€' in text.decode('windows-1252'):
+-                            return 'windows-1252'
+-                    except UnicodeDecodeError:
+-                        pass
+-
+-                return e
++    encodings = (
++        'ascii',
++        'iso-8859-1',
++        # 'windows-1252', # test later
++        'utf-8',
++    )
++    encoding = None
++    for e in encodings:
++        try:
++            text.decode(e)
++        except UnicodeDecodeError:
++            pass
++        else:
++            if 'iso-8859-1' == e:
++                try:
++                    if '€' in text.decode('windows-1252'):
++                        return 'windows-1252'
++                except UnicodeDecodeError:
++                    pass
++
++            return e
+ 
+     return encoding
+ 
diff --git a/pkgs/development/python-modules/encutils/default.nix b/pkgs/development/python-modules/encutils/default.nix
index 37f91db5a007..84b77e0f840e 100644
--- a/pkgs/development/python-modules/encutils/default.nix
+++ b/pkgs/development/python-modules/encutils/default.nix
@@ -18,6 +18,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-OOylrxjOur2L5DwX8UydP7uoPMX3rI46schuJMSyuRo=";
   };
 
+  # expect chardet.detect to return None
+  patches = [ ./chardet6-compat.patch ];
+
   build-system = [ flit-core ];
 
   dependencies = [

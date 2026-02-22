From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lirc: perform PYTHONPATH substitution with a patch
Date: Sun, 22 Feb 2026 11:32:34 +0000
Message-ID: <493000.patch.6743346d39c5@nixpkgs.nixlore.dev>
In-Reply-To: <493000@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000/commits/6743346d39c55092c75ff27aebb070b0166ee79a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is complex enough for a patch, and it is too complex for a
`substituteInPlace` command. A sed command can become a no-op and is
much harder to maintain.
---
 pkgs/by-name/li/lirc/package.nix      |  7 +++----
 pkgs/by-name/li/lirc/pythonpath.patch | 13 +++++++++++++
 2 files changed, 16 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/li/lirc/pythonpath.patch

diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index 5a53ccacdca6..dab65cb7901a 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -51,15 +51,14 @@ stdenv.mkDerivation (finalAttrs: {
     # --with-systemdsystemunitdir
     # https://sourceforge.net/p/lirc/tickets/385/
     ./ubuntu.diff
+
+    # fix overriding PYTHONPATH
+    ./pythonpath.patch
   ];
 
   postPatch = ''
     patchShebangs .
 
-    # fix overriding PYTHONPATH
-    sed -i 's,^PYTHONPATH *= *,PYTHONPATH := $(PYTHONPATH):,' \
-      Makefile.in
-
     # Pull fix for new pyyaml pending upstream inclusion
     #   https://sourceforge.net/p/lirc/git/merge-requests/39/
     substituteInPlace python-pkg/lirc/database.py \
diff --git a/pkgs/by-name/li/lirc/pythonpath.patch b/pkgs/by-name/li/lirc/pythonpath.patch
new file mode 100644
index 000000000000..53605962ecaa
--- /dev/null
+++ b/pkgs/by-name/li/lirc/pythonpath.patch
@@ -0,0 +1,13 @@
+diff --git i/Makefile.in w/Makefile.in
+index d039ed3e9d6a..c40e6eac56ae 100644
+--- i/Makefile.in
++++ w/Makefile.in
+@@ -493,7 +493,7 @@ AUTOMAKE_OPTIONS = 1.5 check-news dist-bzip2 -Wno-portability \
+ 
+ PYTHONPATH1 = $(abs_top_srcdir)/python-pkg/lirc:
+ PYTHONPATH2 = $(abs_top_srcdir)/python-pkg/lirc/lib/.libs
+-PYTHONPATH = $(PYTHONPATH1):$(PYTHONPATH2)
++PYTHONPATH := $(PYTHONPATH):$(PYTHONPATH1):$(PYTHONPATH2)
+ PYLINT = python3-pylint
+ pylint_template = {path}:{line}: [{msg_id}({symbol}), {obj}] {msg}
+ GIT_COMMIT = $(shell git log -1 --pretty=format:%h || echo UNKNOWN)

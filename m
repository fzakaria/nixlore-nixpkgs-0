From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs: fix build with click 8.3.1
Date: Tue, 25 Nov 2025 01:50:59 +0000
Message-ID: <464770.patch.49c38e8fb6be@nixpkgs.nixlore.dev>
In-Reply-To: <464770@nixpkgs.nixlore.dev>
References: <464770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464770/commits/49c38e8fb6be7b7ced763bae86543d3a0552c452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a8512d344fd879bf1ee2f41ec3584b121870358)
---
 .../mkdocs/click-8.3.0-compat.patch           | 25 +++++++++++++++++++
 .../python-modules/mkdocs/default.nix         |  5 ++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs/click-8.3.0-compat.patch

diff --git a/pkgs/development/python-modules/mkdocs/click-8.3.0-compat.patch b/pkgs/development/python-modules/mkdocs/click-8.3.0-compat.patch
new file mode 100644
index 000000000000..5cfabfd9ec26
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs/click-8.3.0-compat.patch
@@ -0,0 +1,25 @@
+diff --git a/mkdocs/__main__.py b/mkdocs/__main__.py
+index c8d40969..3432ff40 100644
+--- a/mkdocs/__main__.py
++++ b/mkdocs/__main__.py
+@@ -253,8 +253,8 @@ def cli():
+ @cli.command(name="serve")
+ @click.option('-a', '--dev-addr', help=dev_addr_help, metavar='<IP:PORT>')
+ @click.option('-o', '--open', 'open_in_browser', help=serve_open_help, is_flag=True)
+-@click.option('--no-livereload', 'livereload', flag_value=False, help=no_reload_help)
+-@click.option('--livereload', 'livereload', flag_value=True, default=True, hidden=True)
++@click.option('--no-livereload', is_flag=True, help=no_reload_help)
++@click.option('--livereload', is_flag=True, hidden=True)
+ @click.option('--dirtyreload', 'build_type', flag_value='dirty', hidden=True)
+ @click.option('--dirty', 'build_type', flag_value='dirty', help=serve_dirty_help)
+ @click.option('-c', '--clean', 'build_type', flag_value='clean', help=serve_clean_help)
+@@ -268,6 +268,9 @@ def serve_command(**kwargs):
+     """Run the builtin development server."""
+     from mkdocs.commands import serve
+ 
++    kwargs['livereload'] = kwargs['livereload'] or not kwargs['no_livereload']
++    del kwargs['no_livereload']
++
+     _enable_warnings()
+     serve.serve(**kwargs)
+ 
diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index 469780d1eaa5..67187308573f 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -48,6 +48,11 @@ buildPythonPackage rec {
     hash = "sha256-JQSOgV12iYE6FubxdoJpWy9EHKFxyKoxrm/7arCn9Ak=";
   };
 
+  patches = [
+    # https://github.com/mkdocs/mkdocs/pull/4065
+    ./click-8.3.0-compat.patch
+  ];
+
   build-system = [
     hatchling
     # babel, setuptools required as "build hooks"

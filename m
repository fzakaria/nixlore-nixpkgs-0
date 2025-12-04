From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] pretalx: fix static output
Date: Thu, 04 Dec 2025 01:08:20 +0000
Message-ID: <467674.patch.e76e162b2955@nixpkgs.nixlore.dev>
In-Reply-To: <467674@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674/commits/e76e162b295532f964c90bef21f2ceef832522a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c47af3ce15e731a99c3368be26e5d332a8150aa)
---
 pkgs/by-name/pr/pretalx/package.nix          | 41 +++++++++++---------
 pkgs/by-name/pr/pretalx/rebuild-no-npm.patch | 21 ++++++++++
 2 files changed, 44 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/pr/pretalx/rebuild-no-npm.patch

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 0bebce349b82..ab931eddd985 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -57,8 +57,8 @@ let
     platforms = lib.platforms.linux;
   };
 
-  frontend = buildNpmPackage {
-    pname = "pretalx-frontend";
+  pretix-schedule-editor = buildNpmPackage {
+    pname = "pretalx-schedule-editorc";
     inherit version src;
 
     sourceRoot = "${src.name}/src/pretalx/frontend/schedule-editor";
@@ -67,6 +67,15 @@ let
 
     npmBuildScript = "build";
 
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp dist/** $out/
+
+      runHook postInstall
+    '';
+
     inherit meta;
   };
 in
@@ -80,10 +89,11 @@ python.pkgs.buildPythonApplication rec {
     "static"
   ];
 
-  postPatch = ''
-    substituteInPlace src/pretalx/common/management/commands/rebuild.py \
-      --replace 'subprocess.check_call(["npm", "run", "build"], cwd=frontend_dir, env=env)' ""
-  '';
+  patches = [
+    # don't run npm during rebuild command, we already use a separate derivation
+    # to build static assets
+    ./rebuild-no-npm.patch
+  ];
 
   nativeBuildInputs = [
     gettext
@@ -169,8 +179,8 @@ python.pkgs.buildPythonApplication rec {
   };
 
   postBuild = ''
-    rm -r ./src/pretalx/frontend/schedule-editor
-    ln -s ${frontend}/lib/node_modules/@pretalx/schedule-editor ./src/pretalx/frontend/schedule-editor
+    # link schedule-editor so it can be picked up in staticfiles lookups
+    ln -s ${pretix-schedule-editor}/** ./src/pretalx/static/
 
     # Generate all static files, see https://docs.pretalx.org/administrator/commands.html#python-m-pretalx-rebuild
     PYTHONPATH=$PYTHONPATH:./src python -m pretalx rebuild
@@ -180,19 +190,14 @@ python.pkgs.buildPythonApplication rec {
     mkdir -p $out/bin
     cp ./src/manage.py $out/bin/pretalx-manage
 
-    # The processed source files are in the static output, except for fonts, which are duplicated.
-    # See <https://github.com/pretalx/pretalx/issues/1585> for more details.
-    find $out/${python.sitePackages}/pretalx/static \
-      -mindepth 1 \
-      -not -path "$out/${python.sitePackages}/pretalx/static/fonts*" \
-      -delete
-
-    # Copy generated static files into dedicated output
+    # Copy and merge static files
     mkdir -p $static
     cp -r ./src/static.dist/** $static/
+    cp -r ${pretix-schedule-editor}/** $static/
 
-    # Copy frontend files
-    ln -s ${frontend}/lib/node_modules/@pretalx/schedule-editor/dist/* $static
+    # And link them into the package for staticfiles lookups
+    rm -rf $out/${python.sitePackages}/pretalx/static
+    ln -s $static/ $out/${python.sitePackages}/pretalx/static
   '';
 
   preCheck = ''
diff --git a/pkgs/by-name/pr/pretalx/rebuild-no-npm.patch b/pkgs/by-name/pr/pretalx/rebuild-no-npm.patch
new file mode 100644
index 000000000000..579a630cda5f
--- /dev/null
+++ b/pkgs/by-name/pr/pretalx/rebuild-no-npm.patch
@@ -0,0 +1,21 @@
+diff --git a/src/pretalx/common/management/commands/rebuild.py b/src/pretalx/common/management/commands/rebuild.py
+index 45c83aab3..8c8c1e590 100644
+--- a/src/pretalx/common/management/commands/rebuild.py
++++ b/src/pretalx/common/management/commands/rebuild.py
+@@ -45,16 +45,6 @@ def handle(self, *args, **options):
+         call_command(
+             "collectstatic", verbosity=silent, interactive=False, clear=options["clear"]
+         )
+-        with override_settings(VITE_IGNORE=True):
+-            frontend_dir = (
+-                Path(__file__).parent.parent.parent.parent / "frontend/schedule-editor/"
+-            )
+-            env = os.environ.copy()
+-            env["OUT_DIR"] = str(settings.STATIC_ROOT)
+-            env["BASE_URL"] = settings.STATIC_URL
+-            if options["npm_install"] or not (frontend_dir / "node_modules").exists():
+-                subprocess.check_call(["npm", "ci"], cwd=frontend_dir)
+-            subprocess.check_call(["npm", "run", "build"], cwd=frontend_dir, env=env)
+ 
+         # This fails if we don't have db access, which is fine
+         with suppress(Exception):

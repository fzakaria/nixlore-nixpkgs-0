From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-admin-sortable2: include missing files
Date: Tue, 28 Jul 2026 12:16:53 +0000
Message-ID: <546652.patch.fa38974e8f09@nixpkgs.nixlore.dev>
In-Reply-To: <546652@nixpkgs.nixlore.dev>
References: <546652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546652/commits/fa38974e8f090f0f2bc2c9847f233aee848b523d
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-admin-sortable2/default.nix        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
index 0f807c961ce5..5f77c758d7e3 100644
--- a/pkgs/development/python-modules/django-admin-sortable2/default.nix
+++ b/pkgs/development/python-modules/django-admin-sortable2/default.nix
@@ -30,6 +30,15 @@ let
       runHook postInstall
     '';
   };
+
+  # This is required to get the unminified adminsortable2.js file used when
+  # DEBUG=False
+  assetsDebug = assets.overrideAttrs {
+    npmBuildFlags = [
+      "--"
+      "--debug"
+    ];
+  };
 in
 
 buildPythonPackage rec {
@@ -42,10 +51,27 @@ buildPythonPackage rec {
 
   preBuild = ''
     install -Dm644 ${assets}/*.js -t adminsortable2/static/adminsortable2/js
+    install -Dm644 ${assetsDebug}/*.js -t adminsortable2/static/adminsortable2/js
   '';
 
   pythonImportsCheck = [ "adminsortable2" ];
 
+  # See https://github.com/jrief/django-admin-sortable2/blob/899402aa0aac301d27dc1c16116dc7c067bf4461/.github/workflows/publish.yml#L37-L50
+  configurePhase =
+    let
+      djangoVersion = lib.versions.majorMinor django.version;
+    in
+    ''
+      mkdir -p adminsortable2/static/adminsortable2/js
+      mkdir -p adminsortable2/templates/adminsortable2/edit_inline
+      cp ${django.src}/django/contrib/admin/static/admin/js/actions.js adminsortable2/static/adminsortable2/js/actions-${djangoVersion}.js
+      cp ${django.src}/django/contrib/admin/templates/admin/edit_inline/stacked.html adminsortable2/templates/adminsortable2/edit_inline/stacked-django-${djangoVersion}.html
+      cp ${django.src}/django/contrib/admin/templates/admin/edit_inline/tabular.html adminsortable2/templates/adminsortable2/edit_inline/tabular-django-${djangoVersion}.html
+      patch -p0 adminsortable2/static/adminsortable2/js/actions-${djangoVersion}.js patches/actions-django-5.2.patch
+      patch -p0 adminsortable2/templates/adminsortable2/edit_inline/stacked-django-${djangoVersion}.html patches/stacked-django-4.0.patch
+      patch -p0 adminsortable2/templates/adminsortable2/edit_inline/tabular-django-${djangoVersion}.html patches/tabular-django-4.0.patch
+    '';
+
   # Tests are very slow (end-to-end with playwright)
   doCheck = false;
 

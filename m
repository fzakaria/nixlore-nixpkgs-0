From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] canaille: 0.3.6 -> 0.4.3
Date: Sat, 31 Oct 2026 18:52:28 +0000
Message-ID: <581494.patch.4a63e7d5bb83@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/4a63e7d5bb833673ff3140a446ec27fd8493b46f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/yaal/canaille/-/blob/0.4.3/CHANGES.rst?ref_type=tags
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 pkgs/by-name/ca/canaille/package.nix          | 72 +++++++++++++------
 2 files changed, 53 insertions(+), 21 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b0fad0cc06da..84c8cf372e2d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -296,6 +296,8 @@
   [migrate the data](https://github.com/suitenumerique/docs/blob/v6.0.0/UPGRADE.md)
   and the [options' docs in the NixOS manual](options.html#opt-services.lasuite-docs.yhub.settings).
 
+- Canaille has been updated to 0.4.0. [The release notes mention migration warnings](https://gitlab.com/yaal/canaille/-/blob/0.4.0/CHANGES.rst?ref_type=tags#040---2026-10-28).
+
 - Grafana with declarative plugins (`services.grafana.declarativePlugins`) no longer
   includes default data-sources as these were split out into apps. Make sure to add
   `grafanaPlugins.tempo`, `grafanaPlugins.prometheus`, `grafanaPlugins.jaeger`
diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index b2ae3a11e5e7..b3b5b17d5ebe 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
+  stdenvNoCC,
   python3,
   fetchFromGitLab,
-  fetchFromGitHub,
+  cacert,
   openldap,
   nixosTests,
   postgresql,
@@ -12,30 +13,50 @@ let
   python = python3.override {
     self = python;
     packageOverrides = _final: prev: {
-      # TODO remove when wtforms has a 3.3 stable release
-      wtforms = prev.wtforms.overridePythonAttrs (_old: rec {
-        version = "3.3.0b3";
-        src = fetchFromGitHub {
-          owner = "wtforms";
-          repo = "wtforms";
-          tag = version;
-          hash = "sha256-h+rzhFPN+N4Jxs9lugvWqNy2eXkXtSCpMW3wp2KgrFk=";
-        };
-      });
+      wtforms = prev.wtforms_3_3;
     };
   };
+  version = "0.4.3";
+  src = fetchFromGitLab {
+    owner = "yaal";
+    repo = "canaille";
+    tag = version;
+    hash = "sha256-n1CSpbl5KfB/IRXPbUOaFcrlKcEGhM7E4yGN0ulSB3Y=";
+  };
+  # Canaille uses it's own build hook to fetch NPM dependencies,
+  # so we just use that instead of fetchNpmDeps
+  frontendDependencies = stdenvNoCC.mkDerivation {
+    pname = "canaille-npm-deps";
+    inherit version src;
+
+    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+    nativeBuildInputs = [
+      (python.withPackages (ps: [ ps.hatchling ]))
+      cacert
+    ];
+
+    buildPhase = ''
+      python -c 'import hatch_build; hatch_build.vendor_static_files()'
+    '';
+
+    installPhase = ''
+      cp -r canaille/static/vendor $out
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-+Sc9/9ST81mIu2NzpDzEeYwzviUnJ7Q0e1JosvYhWBU=";
+  };
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "canaille";
-  version = "0.3.6";
   pyproject = true;
 
-  src = fetchFromGitLab {
-    owner = "yaal";
-    repo = "canaille";
-    tag = finalAttrs.version;
-    hash = "sha256-Zn1MZa4TYNfdVrDmi6KHQxrdK9UfRxYqJpCXVbqnvII=";
-  };
+  inherit version src;
+
+  postPatch = ''
+    ln -s ${frontendDependencies} canaille/static/vendor
+  '';
 
   build-system = with python.pkgs; [
     hatchling
@@ -53,9 +74,12 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     flask-dramatiq
     flask-session
     flask-wtf
-    httpx
+    flask-wtforms-htmx
+    httpx2
     pydantic-settings
     wtforms
+    wtforms-htmx
+    wtforms-htmx-components
   ];
 
   nativeCheckInputs =
@@ -63,6 +87,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     [
       pytestCheckHook
       postgresql
+      cairosvg
       flask-webtest
       pyquery
       pytest-cov-stub
@@ -78,6 +103,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       faker
       time-machine
       pytest-scim2-server
+      pytest-mysql
     ]
     ++ (lib.concatLists (builtins.attrValues finalAttrs.passthru.optional-dependencies));
 
@@ -99,6 +125,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   pytestFlags = [ "--numprocesses=4" ];
 
   disabledTests = [
+    # The NixOS module uses PostgreSQL, no interest in testing mariadb as a target for now
+    "sql:mariadb"
     # Tries to use DNS resolution
     "test_send_new_email_error"
     "test_send_test_email_ssl"
@@ -115,6 +143,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       flask-talisman
       flask-themer
       isodate
+      pillow
       pytz
       zxcvbn-rs-py
     ];
@@ -125,10 +154,11 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     ];
     scim = [
       authlib
-      httpx
       scim2-client
       scim2-models
-    ];
+      scim2-server
+    ]
+    ++ scim2-client.optional-dependencies.httpx2;
     ldap = [
       ldappool
       python-ldap

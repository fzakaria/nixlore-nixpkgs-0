From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] netbox_4_{4,5}: remove as EOL
Date: Mon, 24 Aug 2026 18:00:50 +0000
Message-ID: <556140.patch.8e556f8fded1@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140/commits/8e556f8fded1f8b4e7e231559d99895b54ff845d
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We maintained multiple EOL versions of NetBox in the Nixpkgs for little
benefit, and no proper maintenance. This commit removes EOL versions to
only keep the maintained version of NetBox.
---
 nixos/tests/all-tests.nix                     |   3 -
 nixos/tests/web-apps/netbox-upgrade.nix       |  94 -----------
 .../ne/netbox_4_4/custom-static-root.patch    |  13 --
 pkgs/by-name/ne/netbox_4_4/package.nix        | 134 ----------------
 .../ne/netbox_4_5/custom-static-root.patch    |  13 --
 pkgs/by-name/ne/netbox_4_5/package.nix        | 150 ------------------
 .../plugins/netbox-attachments/package.nix    |  48 ------
 .../netbox_4_5/plugins/netbox-bgp/package.nix |  43 -----
 .../plugins/netbox-config-backup/package.nix  |  54 -------
 .../plugins/netbox-contextmenus/package.nix   |  34 ----
 .../plugins/netbox-contract/package.nix       |  54 -------
 .../plugins/netbox-custom-objects/package.nix |  42 -----
 .../plugins/netbox-data-flows/package.nix     |  42 -----
 .../netbox_4_5/plugins/netbox-dns/package.nix |  37 -----
 .../plugins/netbox-documents/package.nix      |  44 -----
 .../netbox-floorplan-plugin/package.nix       |  47 ------
 .../package.nix                               |  60 -------
 .../plugins/netbox-inventory/package.nix      |  42 -----
 .../plugins/netbox-lifecycle/package.nix      |  46 ------
 .../plugins/netbox-lists/package.nix          |  44 -----
 .../plugins/netbox-napalm-plugin/package.nix  |  54 -------
 .../netbox-plugin-prometheus-sd/package.nix   |  57 -------
 .../plugins/netbox-qrcode/package.nix         |  70 --------
 .../plugins/netbox-reorder-rack/package.nix   |  43 -----
 .../plugins/netbox-routing/package.nix        |  46 ------
 .../plugins/netbox-secrets/package.nix        |  45 ------
 .../plugins/netbox-security/package.nix       |  44 -----
 .../plugins/netbox-topology-views/package.nix |  48 ------
 pkgs/by-name/ne/netbox_4_6/package.nix        |   1 -
 pkgs/top-level/aliases.nix                    |   4 +
 30 files changed, 4 insertions(+), 1452 deletions(-)
 delete mode 100644 nixos/tests/web-apps/netbox-upgrade.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_4/custom-static-root.patch
 delete mode 100644 pkgs/by-name/ne/netbox_4_4/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/custom-static-root.patch
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index da2288b310a7..2ed952719069 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1177,9 +1177,6 @@ in
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
-  netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
-  netbox_4_4 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_4; };
-  netbox_4_5 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_5; };
   netbox_4_6 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_6; };
   netdata = runTest ./netdata.nix;
   netfoil = runTest ./netfoil.nix;
diff --git a/nixos/tests/web-apps/netbox-upgrade.nix b/nixos/tests/web-apps/netbox-upgrade.nix
deleted file mode 100644
index 49bedc973b01..000000000000
--- a/nixos/tests/web-apps/netbox-upgrade.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib, pkgs, ... }:
-let
-  oldNetbox = "netbox_4_5";
-  newNetbox = "netbox_4_6";
-
-  apiVersion =
-    version:
-    lib.pipe version [
-      (lib.splitString ".")
-      (lib.take 2)
-      (lib.concatStringsSep ".")
-    ];
-  oldApiVersion = apiVersion pkgs.${oldNetbox}.version;
-  newApiVersion = apiVersion pkgs.${newNetbox}.version;
-in
-{
-  name = "netbox-upgrade";
-
-  meta.maintainers = with lib.maintainers; [
-    minijackson
-  ];
-
-  node.pkgsReadOnly = false;
-
-  nodes.machine =
-    let
-      pkgs' = pkgs;
-    in
-    { config, pkgs, ... }:
-    {
-      virtualisation.memorySize = 2048;
-      services.netbox = {
-        enable = true;
-        # Pick the NetBox package from this config's "pkgs" argument,
-        # so that `nixpkgs.config.permittedInsecurePackages` works
-        package = pkgs.${oldNetbox};
-
-        nginx = {
-          enable = true;
-          hostname = "localhost";
-        };
-      };
-
-      users.users.nginx.extraGroups = [ "netbox" ];
-
-      networking.firewall.allowedTCPPorts = [ 80 ];
-
-      nixpkgs.config.permittedInsecurePackages = [ pkgs'.${oldNetbox}.name ];
-
-      specialisation.upgrade.configuration.services.netbox.package = lib.mkForce pkgs.${newNetbox};
-    };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
-      machine.wait_for_unit("netbox.target")
-      machine.wait_for_unit("nginx.service")
-      machine.wait_until_succeeds("journalctl --since -1m --unit netbox --grep Listening")
-
-      def api_version(headers):
-          header = [header for header in headers.splitlines() if header.startswith("API-Version:")][0]
-          return header.split()[1]
-
-      def check_api_version(version):
-          # Returns 403 with NetBox >= 4.0,
-          # but we still get the API version in the headers
-          headers = machine.succeed(
-            "curl -sSL http://localhost/api/ --head -H 'Content-Type: application/json'"
-          )
-          t.assertEqual(api_version(headers), version)
-
-      with subtest("NetBox version is the old one"):
-          check_api_version("${oldApiVersion}")
-
-      # Somehow, even though netbox-housekeeping.service has After=netbox.service,
-      # netbox-housekeeping.service and netbox.service still get started at the
-      # same time, making netbox-housekeeping fail (can't really do some house
-      # keeping job if the database is not correctly formed).
-      #
-      # So we don't check that the upgrade went well, we just check that
-      # netbox.service is active, and that netbox-housekeeping can be run
-      # successfully afterwards.
-      #
-      # This is not good UX, but the system should be working nonetheless.
-      machine.execute("${nodes.machine.system.build.toplevel}/specialisation/upgrade/bin/switch-to-configuration test >&2")
-
-      machine.wait_for_unit("netbox.service")
-      machine.succeed("systemctl start netbox-housekeeping.service")
-
-      with subtest("NetBox version is the new one"):
-          check_api_version("${newApiVersion}")
-    '';
-}
diff --git a/pkgs/by-name/ne/netbox_4_4/custom-static-root.patch b/pkgs/by-name/ne/netbox_4_4/custom-static-root.patch
deleted file mode 100644
index c9219fa2b871..000000000000
--- a/pkgs/by-name/ne/netbox_4_4/custom-static-root.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/netbox/netbox/settings.py b/netbox/netbox/settings.py
-index 2de06dd10..00406af48 100644
---- a/netbox/netbox/settings.py
-+++ b/netbox/netbox/settings.py
-@@ -410,7 +412,7 @@ USE_X_FORWARDED_HOST = True
- X_FRAME_OPTIONS = 'SAMEORIGIN'
- 
- # Static files (CSS, JavaScript, Images)
--STATIC_ROOT = BASE_DIR + '/static'
-+STATIC_ROOT = getattr(configuration, 'STATIC_ROOT', os.path.join(BASE_DIR, 'static')).rstrip('/')
- STATIC_URL = f'/{BASE_PATH}static/'
- STATICFILES_DIRS = (
-     os.path.join(BASE_DIR, 'project-static', 'dist'),
diff --git a/pkgs/by-name/ne/netbox_4_4/package.nix b/pkgs/by-name/ne/netbox_4_4/package.nix
deleted file mode 100644
index 8ee3b56beb30..000000000000
--- a/pkgs/by-name/ne/netbox_4_4/package.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  plugins ? _ps: [ ],
-  nixosTests,
-  nix-update-script,
-}:
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = _final: prev: { django = prev.django_5; };
-  };
-
-  extraBuildInputs = plugins py.pkgs;
-in
-py.pkgs.buildPythonApplication rec {
-  pname = "netbox";
-  version = "4.4.10";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox";
-    tag = "v${version}";
-    hash = "sha256-a0OwVZgeoyEH+xoXfUs0nV6N6IaOCULJpgJBRJdYs10=";
-  };
-
-  patches = [
-    ./custom-static-root.patch
-  ];
-
-  dependencies =
-    (
-      with py.pkgs;
-      [
-        colorama
-        django
-        django-cors-headers
-        django-debug-toolbar
-        django-filter
-        django-graphiql-debug-toolbar
-        django-htmx
-        django-mptt
-        django-pglocks
-        django-prometheus
-        django-redis
-        django-rq
-        django-storages
-        django-tables2
-        django-taggit
-        django-timezone-field
-        djangorestframework
-        drf-spectacular
-        drf-spectacular-sidecar
-        feedparser
-        jinja2
-        markdown
-        netaddr
-        nh3
-        pillow
-        psycopg
-        pyyaml
-        requests
-        social-auth-core
-        social-auth-app-django
-        sorl-thumbnail
-        strawberry-graphql
-        strawberry-graphql-django
-        svgwrite
-        tablib
-
-        # Optional dependencies, kept here for backward compatibility
-
-        # for the S3 data source backend
-        boto3
-        # for Git data source backend
-        dulwich
-        # for error reporting
-        sentry-sdk
-      ]
-      ++ psycopg.optional-dependencies.c
-      ++ psycopg.optional-dependencies.pool
-      ++ social-auth-core.optional-dependencies.openidconnect
-    )
-    ++ extraBuildInputs;
-
-  nativeBuildInputs = with py.pkgs; [
-    mkdocs-material
-    mkdocs-material-extensions
-    mkdocstrings
-    mkdocstrings-python
-  ];
-
-  postBuild = ''
-    PYTHONPATH=$PYTHONPATH:netbox/
-    ${py.interpreter} -m mkdocs build
-  '';
-
-  installPhase = ''
-    mkdir -p $out/opt/netbox
-    cp -r . $out/opt/netbox
-    chmod +x $out/opt/netbox/netbox/manage.py
-    makeWrapper $out/opt/netbox/netbox/manage.py $out/bin/netbox \
-      --prefix PYTHONPATH : "$PYTHONPATH"
-  '';
-
-  passthru = {
-    python = py;
-    # PYTHONPATH of all dependencies used by the package
-    pythonPath = py.pkgs.makePythonPath dependencies;
-    inherit (py.pkgs) gunicorn;
-    tests = {
-      netbox = nixosTests.netbox_4_4;
-      inherit (nixosTests) netbox-upgrade;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/netbox-community/netbox";
-    changelog = "https://github.com/netbox-community/netbox/blob/${src.tag}/docs/release-notes/version-${lib.versions.majorMinor version}.md";
-    description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
-    mainProgram = "netbox";
-    license = lib.licenses.asl20;
-    knownVulnerabilities = [
-      "Netbox Version ${version} is EOL; please upgrade by following the current release notes instructions"
-    ];
-    maintainers = with lib.maintainers; [
-      minijackson
-      transcaffeine
-    ];
-  };
-}
diff --git a/pkgs/by-name/ne/netbox_4_5/custom-static-root.patch b/pkgs/by-name/ne/netbox_4_5/custom-static-root.patch
deleted file mode 100644
index c9219fa2b871..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/custom-static-root.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/netbox/netbox/settings.py b/netbox/netbox/settings.py
-index 2de06dd10..00406af48 100644
---- a/netbox/netbox/settings.py
-+++ b/netbox/netbox/settings.py
-@@ -410,7 +412,7 @@ USE_X_FORWARDED_HOST = True
- X_FRAME_OPTIONS = 'SAMEORIGIN'
- 
- # Static files (CSS, JavaScript, Images)
--STATIC_ROOT = BASE_DIR + '/static'
-+STATIC_ROOT = getattr(configuration, 'STATIC_ROOT', os.path.join(BASE_DIR, 'static')).rstrip('/')
- STATIC_URL = f'/{BASE_PATH}static/'
- STATICFILES_DIRS = (
-     os.path.join(BASE_DIR, 'project-static', 'dist'),
diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
deleted file mode 100644
index 29d961f48691..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  fetchpatch2,
-  plugins ? _ps: [ ],
-  nixosTests,
-  nix-update-script,
-}:
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = _final: prev: { django = prev.django_5; };
-  };
-
-  extraBuildInputs = plugins py.pkgs;
-in
-py.pkgs.buildPythonApplication rec {
-  pname = "netbox";
-  version = "4.5.10";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox";
-    tag = "v${version}";
-    hash = "sha256-ilhjRWoV2Z1e1sAiRT9PEGhhnznkKRp5RnV3lUdnBRQ=";
-  };
-
-  patches = [
-    ./custom-static-root.patch
-    # TODO: check if change is applied upstream before upgrading to NetBox v4.6
-    (fetchpatch2 {
-      name = "upgrade-django-tables2-v3.0.patch";
-      url = "https://github.com/netbox-community/netbox/commit/d57346d9f0eef8126eafcd5033ea43864faeaf0d.patch";
-      hash = "sha256-6/wdd8wDVT4eqDKMNx8tmoPTDvw8OE7atf9nzg3LZzk=";
-    })
-  ];
-
-  dependencies =
-    (
-      with py.pkgs;
-      [
-        colorama
-        django
-        django-cors-headers
-        django-debug-toolbar
-        django-filter
-        django-graphiql-debug-toolbar
-        django-htmx
-        django-mptt
-        django-pglocks
-        django-prometheus
-        django-redis
-        django-rq
-        django-storages
-        django-tables2
-        django-taggit
-        django-timezone-field
-        djangorestframework
-        drf-spectacular
-        drf-spectacular-sidecar
-        feedparser
-        jinja2
-        markdown
-        netaddr
-        nh3
-        pillow
-        psycopg
-        pyyaml
-        requests
-        social-auth-core
-        social-auth-app-django
-        sorl-thumbnail
-        strawberry-graphql
-        strawberry-graphql-django
-        svgwrite
-        tablib
-
-        # Optional dependencies, kept here for backward compatibility
-
-        # for the S3 data source backend
-        boto3
-        # for Git data source backend
-        dulwich
-        # for error reporting
-        sentry-sdk
-      ]
-      ++ psycopg.optional-dependencies.c
-      ++ psycopg.optional-dependencies.pool
-      ++ social-auth-core.optional-dependencies.openidconnect
-    )
-    ++ extraBuildInputs;
-
-  nativeBuildInputs = with py.pkgs; [
-    mkdocs-material
-    mkdocs-material-extensions
-    mkdocstrings
-    mkdocstrings-python
-  ];
-
-  postBuild = ''
-    PYTHONPATH=$PYTHONPATH:netbox/
-    ${py.interpreter} -m mkdocs build
-  '';
-
-  installPhase = ''
-    mkdir -p $out/opt/netbox
-    cp -r . $out/opt/netbox
-    chmod +x $out/opt/netbox/netbox/manage.py
-    makeWrapper $out/opt/netbox/netbox/manage.py $out/bin/netbox \
-      --prefix PYTHONPATH : "$PYTHONPATH"
-  '';
-
-  passthru = {
-    python = py;
-    # PYTHONPATH of all dependencies used by the package
-    pythonPath = py.pkgs.makePythonPath dependencies;
-    inherit (py.pkgs) gunicorn;
-    tests = {
-      netbox = nixosTests.netbox_4_5;
-      inherit (nixosTests) netbox-upgrade;
-    };
-    updateScript = nix-update-script { };
-    plugins = lib.recurseIntoAttrs (
-      lib.makeExtensible (
-        self:
-        lib.packagesFromDirectoryRecursive {
-          inherit (py.pkgs) callPackage;
-          directory = ./plugins;
-        }
-      )
-    );
-  };
-
-  meta = {
-    homepage = "https://github.com/netbox-community/netbox";
-    changelog = "https://github.com/netbox-community/netbox/blob/${src.tag}/docs/release-notes/version-${lib.versions.majorMinor version}.md";
-    description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
-    mainProgram = "netbox";
-    license = lib.licenses.asl20;
-    knownVulnerabilities = [
-      "Netbox Version ${version} is EOL; please upgrade by following the current release notes instructions"
-    ];
-    maintainers = with lib.maintainers; [
-      minijackson
-      transcaffeine
-    ];
-  };
-}
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
deleted file mode 100644
index 9eeb282dbfba..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  python,
-  netbox,
-  django,
-  netaddr,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-attachments";
-  version = "11.2.1";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "Kani999";
-    repo = "netbox-attachments";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vljF55gYykxHnitYoag9G8PzAxjRe4YpPmu8gGMNMd8=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_attachments" ];
-
-  meta = {
-    description = "Plugin to manage attachments for any model";
-    homepage = "https://github.com/Kani999/netbox-attachments";
-    changelog = "https://github.com/Kani999/netbox-attachments/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
deleted file mode 100644
index 0534c7d98d39..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-bgp";
-  version = "0.19.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-bgp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6LZLsUPC9L9L19KeXJilJvmZYcl6YwqysGO8nFAUmcI=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_bgp" ];
-
-  meta = {
-    description = "NetBox plugin for BGP related objects documentation";
-    homepage = "https://github.com/netbox-community/netbox-bgp";
-    changelog = "https://github.com/netbox-community/netbox-bgp/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
deleted file mode 100644
index deb9ab1cee60..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-  netboxPlugins,
-  pydriller,
-}:
-let
-  inherit (netboxPlugins) netbox-napalm-plugin;
-in
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-config-backup";
-  version = "2.2.2";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-config-backup";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-PT7/RCpB7SAinQ8McQV59b9ouqqUSoEqEj0ultL37cs=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonRemoveDeps = [ "uuid" ]; # python builtin
-
-  dependencies = [
-    netbox-napalm-plugin
-    pydriller
-  ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_config_backup" ];
-
-  meta = {
-    description = "NetBox plugin for configuration backups using napalm";
-    homepage = "https://github.com/DanSheps/netbox-config-backup";
-    changelog = "https://github.com/DanSheps/netbox-config-backup/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
deleted file mode 100644
index 9c6097b6ebeb..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-contextmenus";
-  version = "1.4.14";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "PieterL75";
-    repo = "netbox_contextmenus";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
-  };
-
-  build-system = [ setuptools ];
-
-  # pythonImportsCheck fails due to improperly configured django app
-
-  meta = {
-    description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
-    homepage = "https://github.com/PieterL75/netbox_contextmenus/";
-    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
deleted file mode 100644
index 0031f5f27c9d..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  python,
-  fetchFromGitHub,
-  setuptools,
-  python-dateutil,
-  drf-yasg,
-  netbox,
-  netaddr,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-contract";
-  version = "2.4.7";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "mlebreuil";
-    repo = "netbox-contract";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kCb2wOu3bf1y/p5kdjpPivxZmwdmLAUV3nIb1Y/Viiw=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    python-dateutil
-    drf-yasg
-  ];
-
-  # running tests requires initialized django project
-  nativeCheckInputs = [
-    netbox
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_contract" ];
-
-  meta = {
-    description = "Contract plugin for netbox";
-    homepage = "https://github.com/mlebreuil/netbox-contract";
-    changelog = "https://github.com/mlebreuil/netbox-contract/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix
deleted file mode 100644
index 987236a2cc56..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-custom-objects/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-custom-objects";
-  version = "0.6.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "netboxlabs";
-    repo = "netbox-custom-objects";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HnA2CJL0EOJctQpsu/G+9fULBIa8rrrYNiT0aaDw/rI=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_custom_objects" ];
-
-  meta = {
-    description = "NetBox plugin to create new object types";
-    homepage = "https://github.com/netboxlabs/netbox-custom-objects";
-    changelog = "https://github.com/netboxlabs/netbox-custom-objects/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.netboxLimitedUse;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
deleted file mode 100644
index 1d444e76ec38..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-data-flows";
-  version = "1.5.2";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "Alef-Burzmali";
-    repo = "netbox-data-flows";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fry8AK0qgPs+QC5L2oilGSY68m1Y9KHWQ/QOzQ7B2+k=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_data_flows" ];
-
-  meta = {
-    description = "NetBox plugin to document data flows between systems and applications";
-    homepage = "https://github.com/Alef-Burzmali/netbox-data-flows";
-    changelog = "https://github.com/Alef-Burzmali/netbox-data-flows/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix
deleted file mode 100644
index b43b265ca17c..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  dnspython,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-plugin-dns";
-  version = "1.5.11";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "peteeckel";
-    repo = "netbox-plugin-dns";
-    tag = finalAttrs.version;
-    hash = "sha256-9YMUrxqjyp9qixETAf/MpSTKO4HnItPH1qQ1MqGPcv4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    dnspython
-  ];
-
-  # pythonImportsCheck fails due to improperly configured django app
-
-  meta = {
-    description = "Netbox plugin for managing DNS data";
-    homepage = "https://github.com/peteeckel/netbox-plugin-dns";
-    changelog = "https://github.com/peteeckel/netbox-plugin-dns/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
deleted file mode 100644
index 2110755a3b77..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  drf-extra-fields,
-  python,
-  netbox,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-documents";
-  version = "0.8.4";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "jasonyates";
-    repo = "netbox-documents";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6t7r/98UILL73JT1TwUBAqygQOtOWj1s1bY7IbRcUKQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ drf-extra-fields ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_documents" ];
-
-  meta = {
-    description = "Plugin designed to facilitate the storage of site, circuit, device type and device specific documents within NetBox";
-    homepage = "https://github.com/jasonyates/netbox-documents";
-    changelog = "https://github.com/jasonyates/netbox-documents/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
deleted file mode 100644
index 0dc6c7954a4d..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  django,
-  netaddr,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-floorplan-plugin";
-  version = "0.9.1";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-floorplan-plugin";
-    tag = finalAttrs.version;
-    hash = "sha256-0EeE5NrImbCs6xqrSTGupXOuv455EfNXgcLVix2HTPs=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_floorplan" ];
-
-  meta = {
-    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
-    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
-    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ cobalt ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
deleted file mode 100644
index dc8c15c06ec7..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  django,
-  netaddr,
-  numpy,
-  psycopg,
-  requests,
-
-  # tests
-  netbox,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-interface-synchronization";
-  version = "4.5.8";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "NetTech2001";
-    repo = "netbox-interface-synchronization";
-    tag = finalAttrs.version;
-    hash = "sha256-DZ1xOfHop/rASWbBzVILVqvll94tQM7tRiSXwOo/QQI=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    django
-    netaddr
-    requests
-    numpy
-    psycopg # not specified in pyproject.toml, but required at import time
-  ];
-
-  # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_interface_synchronization" ];
-
-  meta = {
-    description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
-    homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
-    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix
deleted file mode 100644
index 8980785adbe9..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-inventory";
-  version = "2.5.1";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "ArnesSI";
-    repo = "netbox-inventory";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6MIYwz11YZhu3ksM7iAfKACKIKpuq283DTzaRR3lcXA=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_inventory" ];
-
-  meta = {
-    description = "NetBox plugin to manage hardware inventory";
-    homepage = "https://github.com/ArnesSI/netbox-inventory";
-    changelog = "https://github.com/ArnesSI/netbox-inventory/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
deleted file mode 100644
index c744d28dc46b..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-  django-polymorphic,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-lifecycle";
-  version = "1.1.9";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-lifecycle";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-iCBlwhaf6IFdni7FQyRPtRJVwt04w0Jc4R0CeQlIWCY=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_lifecycle" ];
-
-  dependencies = [ django-polymorphic ];
-
-  meta = {
-    description = "NetBox plugin for managing Hardware EOL/EOS, and Support Contracts";
-    homepage = "https://github.com/DanSheps/netbox-lifecycle";
-    changelog = "https://github.com/DanSheps/netbox-lifecycle/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
deleted file mode 100644
index 1ea85a1d8dfb..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  netbox,
-  pytestCheckHook,
-  python,
-  django-polymorphic,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-lists";
-  version = "4.0.4";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "devon-mar";
-    repo = "netbox-lists";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-RRUuvoeB3xfqlZr1v1zpRdmVZK9av52ZsADOh9s4toQ=";
-  };
-
-  build-system = [ hatchling ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_lists" ];
-
-  meta = {
-    description = "NetBox plugin to generate IP and prefix lists. Integrates with Ansible, Terraform, Prometheus, Oxidized and more";
-    homepage = "https://github.com/devon-mar/netbox-lists";
-    changelog = "https://github.com/devon-mar/netbox-lists/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
deleted file mode 100644
index 4b0bb3f76d3a..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  napalm,
-  django,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-napalm-plugin";
-  version = "0.3.4";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-napalm-plugin";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-PdX69SS0SAeUuN2zwcv54Ooih1hyR9a19e7sc5tJvuQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ napalm ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'napalm<5.0' 'napalm'
-  '';
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_napalm_plugin" ];
-
-  meta = {
-    description = "Netbox plugin for Napalm integration";
-    homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
-    changelog = "https://github.com/netbox-community/netbox-napalm-plugin/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
deleted file mode 100644
index b5596ff7a7a7..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  django,
-  netaddr,
-  netbox,
-  psycopg,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-plugin-prometheus-sd";
-  version = "1.3.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "FlxPeters";
-    repo = "netbox-plugin-prometheus-sd";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2SVfWkw6/AkDihWp9chU8rTqLiSn9ax4uLaK1xydfGM=";
-  };
-
-  postPatch = ''
-    substituteInPlace netbox_prometheus_sd/__init__.py \
-      --replace-fail "from extras.plugins import PluginConfig" "from netbox.plugins import PluginConfig"
-  '';
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    django
-    netaddr
-    psycopg # not specified in pyproject.toml, but required at import time
-  ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_prometheus_sd" ];
-
-  meta = {
-    description = "Netbox plugin to provide Netbox entries to Prometheus HTTP service discovery";
-    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
-    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ xanderio ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
deleted file mode 100644
index 39e8d2b816e5..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  pillow,
-  qrcode,
-  psycopg2,
-
-  # nativeCheckInputs
-  django,
-  netaddr,
-  netbox,
-
-  nix-update-script,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-qrcode";
-  version = "0.0.21";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-qrcode";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-A4qjpbfTULzS0UchUN9eX8jZmwoX/ej/18L/YAB8dKA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    qrcode
-    pillow
-  ];
-
-  nativeCheckInputs = [
-    django
-    netaddr
-    netbox
-    psycopg2 # not specified in pyproject.toml, but required at import time
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_qrcode" ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^v(\\d+\\.\\d+\\.\\d+)$"
-    ];
-  };
-
-  meta = {
-    description = "Netbox plugin for generate QR codes for objects: Rack, Device, Cable";
-    homepage = "https://github.com/netbox-community/netbox-qrcode";
-    changelog = "https://github.com/netbox-community/netbox-qrcode/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
deleted file mode 100644
index 9e41b6cef014..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-reorder-rack";
-  version = "1.1.4";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-reorder-rack";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  checkInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_reorder_rack" ];
-
-  meta = {
-    description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
-    homepage = "https://github.com/netbox-community/netbox-reorder-rack";
-    changelog = "https://github.com/netbox-community/netbox-reorder-rack/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ minijackson ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
deleted file mode 100644
index bb46f0909bd6..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-  django-polymorphic,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-routing";
-  version = "0.4.3";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-routing";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_routing" ];
-
-  dependencies = [ django-polymorphic ];
-
-  meta = {
-    description = "NetBox plugin for tracking all kinds of routing information";
-    homepage = "https://github.com/DanSheps/netbox-routing";
-    changelog = "https://github.com/DanSheps/netbox-routing/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix
deleted file mode 100644
index 5ca3ac286b85..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  pycryptodome,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-secrets";
-  version = "3.0.2";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "Onemind-Services-LLC";
-    repo = "netbox-secrets";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4qUbzQTfSCXT7b8DfrsP9y3tatJZa5F40kl9tuMKed4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pycryptodome ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_secrets" ];
-
-  meta = {
-    description = "NetBox plugin to enhance secret management with encrypted storage and flexible, user-friendly features";
-    homepage = "https://github.com/Onemind-Services-LLC/netbox-secrets";
-    changelog = "https://github.com/Onemind-Services-LLC/netbox-secrets/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
deleted file mode 100644
index e04649d0444a..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  pytestCheckHook,
-  python,
-  django-polymorphic,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-security";
-  version = "1.4.5";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "andy-shady-org";
-    repo = "netbox-security";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-DGiuQignYPSTFFm0RkDl5kwYQJNKbRdgdmIZ1DKXkGs=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-
-  pythonImportsCheck = [ "netbox_security" ];
-
-  meta = {
-    description = "NetBox plugin covering various security and NAT related models";
-    homepage = "https://github.com/andy-shady-org/netbox-security";
-    changelog = "https://github.com/andy-shady-org/netbox-security/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix
deleted file mode 100644
index d502f5d0a70d..000000000000
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  django,
-  netaddr,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  pname = "netbox-topology-views";
-  version = "4.5.1";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-topology-views";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-uKxIu8IPeEwBdRbtQaLWGwLnxvFyJ5FrScsU/ufyTuM=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_topology_views" ];
-
-  meta = {
-    description = "Netbox plugin for generate topology views/maps from your devices";
-    homepage = "https://github.com/netbox-community/netbox-topology-views";
-    changelog = "https://github.com/netbox-community/netbox-topology-views/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/package.nix b/pkgs/by-name/ne/netbox_4_6/package.nix
index 73f3a1afd295..fa470b8446c5 100644
--- a/pkgs/by-name/ne/netbox_4_6/package.nix
+++ b/pkgs/by-name/ne/netbox_4_6/package.nix
@@ -121,7 +121,6 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     inherit (py.pkgs) gunicorn;
     tests = {
       netbox = nixosTests.netbox_4_6;
-      inherit (nixosTests) netbox-upgrade;
     };
     updateScript = nix-update-script { };
     plugins = lib.recurseIntoAttrs (
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50cdb9e8730c..190cf95d8eec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1749,6 +1749,10 @@ mapAliases {
   neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
   neofetch = throw "'neofetch' has been removed because it was unmaintained upstream. Consider using the updated fork 'neowofetch' provided by the 'hyfetch' package or the alternative 'fastfetch' instead."; # Added 2026-03-02
   netbox_4_1 = throw "netbox 4.1 series has been removed as it was EOL"; # Added 2025-10-14
+  netbox_4_2 = throw "netbox 4.2 series has been removed as it was EOL"; # Added 2026-08-24
+  netbox_4_3 = throw "netbox 4.3 series has been removed as it was EOL"; # Added 2026-08-24
+  netbox_4_4 = throw "netbox 4.4 series has been removed as it was EOL"; # Added 2026-08-24
+  netbox_4_5 = throw "netbox 4.5 series has been removed as it was EOL"; # Added 2026-08-24
   netbsdCross = throw "'netbsdCross' has been renamed to/replaced by 'netbsd'"; # Converted to throw 2025-10-27
   netsurf.browser = throw "'netsurf.browser' has been renamed to/replaced by 'netsurf-browser'"; # Converted to throw 2025-10-27
   netsurf.buildsystem = throw "'netsurf.buildsystem' has been renamed to/replaced by 'netsurf-buildsystem'"; # Converted to throw 2025-10-27

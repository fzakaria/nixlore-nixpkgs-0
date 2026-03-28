From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcehut.*,nixos/sourcehut,nixosTests.sourcehut: re-add
Date: Sat, 28 Mar 2026 20:43:53 +0000
Message-ID: <504488.patch.cfb56b950821@nixpkgs.nixlore.dev>
In-Reply-To: <504488@nixpkgs.nixlore.dev>
References: <504488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504488/commits/cfb56b950821d1daee131ac6fa87f59a20e43be7
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-package sourcehut from latest upstream versions. All repositories
have recent 2025/2026 commits.
I have bandwidth to maintain them for the foreseeable future.

Packages:
- builds.sr.ht unstable-2026-03-04
- core.sr.ht 0.83.0
- git.sr.ht 0.96.4
- hub.sr.ht 0.27.5
- lists.sr.ht 0.70.4
- man.sr.ht unstable-2026-02-24
- meta.sr.ht 0.87.1
- pages.sr.ht 0.17.12
- paste.sr.ht unstable-2026-01-27
- todo.sr.ht 0.84.2

I picked up from the previous packaging with some changes:
- Single buildGoModule per service (was one per Go binary)
- No modRoot; upstream repos now use a single root go.mod
- hg.sr.ht dropped (upstream repo abandoned since 2019)
- git.sr.ht: dispatch/keys binaries removed, http-clone added
- No core-go-update patches needed (upstream deps are current)
---
 nixos/doc/manual/redirects.json               |   12 +
 nixos/modules/module-list.nix                 |    1 +
 nixos/modules/rename.nix                      |    3 -
 .../services/misc/sourcehut/default.md        |   99 ++
 .../services/misc/sourcehut/default.nix       | 1392 +++++++++++++++++
 .../services/misc/sourcehut/service.nix       |  497 ++++++
 nixos/tests/all-tests.nix                     |    1 +
 nixos/tests/sourcehut/builds.nix              |   60 +
 nixos/tests/sourcehut/default.nix             |    6 +
 nixos/tests/sourcehut/git.nix                 |  106 ++
 nixos/tests/sourcehut/nodes/common.nix        |  117 ++
 .../version-management/sourcehut/builds.nix   |  101 ++
 .../version-management/sourcehut/core.nix     |   91 ++
 .../version-management/sourcehut/default.nix  |   47 +
 .../sourcehut/fix-gqlgen-trimpath.nix         |   48 +
 .../version-management/sourcehut/git.nix      |   95 ++
 .../version-management/sourcehut/hub.nix      |   89 ++
 .../version-management/sourcehut/lists.nix    |   90 ++
 .../version-management/sourcehut/man.nix      |   86 +
 .../version-management/sourcehut/meta.nix     |   99 ++
 .../version-management/sourcehut/pages.nix    |   49 +
 .../version-management/sourcehut/paste.nix    |   87 ++
 .../version-management/sourcehut/scm.nix      |   45 +
 .../version-management/sourcehut/todo.nix     |   81 +
 .../version-management/sourcehut/update.sh    |   88 ++
 pkgs/top-level/aliases.nix                    |    1 -
 pkgs/top-level/all-packages.nix               |    2 +
 27 files changed, 3389 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/misc/sourcehut/default.md
 create mode 100644 nixos/modules/services/misc/sourcehut/default.nix
 create mode 100644 nixos/modules/services/misc/sourcehut/service.nix
 create mode 100644 nixos/tests/sourcehut/builds.nix
 create mode 100644 nixos/tests/sourcehut/default.nix
 create mode 100644 nixos/tests/sourcehut/git.nix
 create mode 100644 nixos/tests/sourcehut/nodes/common.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/builds.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/core.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/default.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/git.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/hub.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/lists.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/man.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/meta.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/pages.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/paste.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/scm.nix
 create mode 100644 pkgs/applications/version-management/sourcehut/todo.nix
 create mode 100755 pkgs/applications/version-management/sourcehut/update.sh

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 7bf88472148e..40df3dcd74e0 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -65,6 +65,18 @@
   "module-services-keycloak-unix-socket": [
     "index.html#module-services-keycloak-unix-socket"
   ],
+  "module-services-srht": [
+    "index.html#module-services-srht"
+  ],
+  "module-services-srht-basic-usage": [
+    "index.html#module-services-srht-basic-usage"
+  ],
+  "module-services-srht-configuration": [
+    "index.html#module-services-srht-configuration"
+  ],
+  "module-services-srht-httpd": [
+    "index.html#module-services-srht-httpd"
+  ],
   "module-services-tandoor-recipes-migrating-media-option-move": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-move",
     "index.html#module-services-tandoor-recipes-migrating-media-option-1"
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df81fa95aca2..dd58dde848ea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -961,6 +961,7 @@
   ./services/misc/sickbeard.nix
   ./services/misc/snapper.nix
   ./services/misc/soft-serve.nix
+  ./services/misc/sourcehut/default.nix
   ./services/misc/spice-autorandr.nix
   ./services/misc/spice-vdagentd.nix
   ./services/misc/spice-webdavd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 8843fdd68f79..437e8cc96fa1 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -322,9 +322,6 @@ in
     (mkRemovedOptionModule [ "services" "statsd" ] ''
       The statsd module was removed because the packages it uses have been removed from nixpkgs.
     '')
-    (mkRemovedOptionModule [ "services" "sourcehut" ] ''
-      The sourcehut packages and the corresponding module have been removed due to being broken and unmaintained.
-    '')
     (mkRemovedOptionModule [ "services" "tvheadend" ]
       "The tvheadend package and the corresponding module have been removed as nobody was willing to maintain them and they were stuck on an unmaintained version that required FFmpeg 4; please see https://github.com/NixOS/nixpkgs/pull/332259 if you are interested in maintaining a newer version."
     )
diff --git a/nixos/modules/services/misc/sourcehut/default.md b/nixos/modules/services/misc/sourcehut/default.md
new file mode 100644
index 000000000000..110bf4ae8fc6
--- /dev/null
+++ b/nixos/modules/services/misc/sourcehut/default.md
@@ -0,0 +1,99 @@
+# Sourcehut {#module-services-srht}
+
+[Sourcehut](https://sr.ht.com/) is an open-source,
+self-hostable software development platform. The server setup can be automated using
+[services.sourcehut](#opt-services.sourcehut.enable).
+
+## Basic usage {#module-services-srht-basic-usage}
+
+Sourcehut is a Python and Go based set of applications.
+This NixOS module also provides basic configuration integrating Sourcehut into locally running
+`services.nginx`, `services.redis.servers.sourcehut`, `services.postfix`
+and `services.postgresql` services.
+
+A very basic configuration may look like this:
+```nix
+{ pkgs, ... }:
+let
+  fqdn =
+    let
+      join = hostName: domain: hostName + optionalString (domain != null) ".${domain}";
+    in
+    join config.networking.hostName config.networking.domain;
+in
+{
+
+  networking = {
+    hostName = "srht";
+    domain = "tld";
+    firewall.allowedTCPPorts = [
+      22
+      80
+      443
+    ];
+  };
+
+  services.sourcehut = {
+    enable = true;
+    git.enable = true;
+    man.enable = true;
+    meta.enable = true;
+    nginx.enable = true;
+    postfix.enable = true;
+    postgresql.enable = true;
+    redis.enable = true;
+    settings = {
+      "sr.ht" = {
+        environment = "production";
+        global-domain = fqdn;
+        origin = "https://${fqdn}";
+        # Produce keys with srht-keygen from sourcehut.coresrht.
+        network-key = "/run/keys/path/to/network-key";
+        service-key = "/run/keys/path/to/service-key";
+      };
+      webhooks.private-key = "/run/keys/path/to/webhook-key";
+    };
+  };
+
+  security.acme.certs."${fqdn}".extraDomainNames = [
+    "meta.${fqdn}"
+    "man.${fqdn}"
+    "git.${fqdn}"
+  ];
+
+  services.nginx = {
+    enable = true;
+    # only recommendedProxySettings are strictly required, but the rest make sense as well.
+    recommendedTlsSettings = true;
+    recommendedOptimisation = true;
+    recommendedGzipSettings = true;
+    recommendedProxySettings = true;
+
+    # Settings to setup what certificates are used for which endpoint.
+    virtualHosts = {
+      "${fqdn}".enableACME = true;
+      "meta.${fqdn}".useACMEHost = fqdn;
+      "man.${fqdn}".useACMEHost = fqdn;
+      "git.${fqdn}".useACMEHost = fqdn;
+    };
+  };
+}
+```
+
+  The `hostName` option is used internally to configure the nginx
+reverse-proxy. The `settings` attribute set is
+used by the configuration generator and the result is placed in `/etc/sr.ht/config.ini`.
+
+## Configuration {#module-services-srht-configuration}
+
+All configuration parameters are also stored in
+`/etc/sr.ht/config.ini` which is generated by
+the module and linked from the store to ensure that all values from `config.ini`
+can be modified by the module.
+
+## Using an alternative webserver as reverse-proxy (e.g. `httpd`) {#module-services-srht-httpd}
+
+By default, `nginx` is used as reverse-proxy for `sourcehut`.
+However, it's possible to use e.g. `httpd` by explicitly disabling
+`nginx` using [](#opt-services.nginx.enable) and fixing the
+`settings`.
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
new file mode 100644
index 000000000000..ff721445d79d
--- /dev/null
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -0,0 +1,1392 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  inherit (builtins) head tail;
+  inherit (lib) generators maintainers types;
+  inherit (lib.attrsets)
+    attrValues
+    filterAttrs
+    mapAttrs
+    mapAttrsToList
+    recursiveUpdate
+    ;
+  inherit (lib.lists) flatten optional optionals;
+  inherit (lib.options)
+    literalExpression
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    ;
+  inherit (lib.strings)
+    concatMapStringsSep
+    concatStringsSep
+    optionalString
+    versionOlder
+    ;
+  inherit (lib.trivial) mapNullable;
+  inherit (lib.modules)
+    mkBefore
+    mkDefault
+    mkForce
+    mkIf
+    mkMerge
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    ;
+  inherit (config.services)
+    nginx
+    postfix
+    postgresql
+    redis
+    ;
+  inherit (config.users) users groups;
+  cfg = config.services.sourcehut;
+  domain = cfg.settings."sr.ht".global-domain;
+  settingsFormat = pkgs.formats.ini {
+    listToValue = concatMapStringsSep "," (generators.mkValueStringDefault { });
+    mkKeyValue =
+      k: v:
+      optionalString (v != null) (
+        generators.mkKeyValueDefault {
+          mkValueString =
+            v:
+            if v == true then
+              "yes"
+            else if v == false then
+              "no"
+            else
+              generators.mkValueStringDefault { } v;
+        } "=" k v
+      );
+  };
+  configIniOfService =
+    srv:
+    settingsFormat.generate "sourcehut-${srv}-config.ini"
+      # Each service needs access to only a subset of sections (and secrets).
+      (
+        filterAttrs (k: v: v != null) (
+          mapAttrs
+            (
+              section: v:
+              let
+                srvMatch = builtins.match "^([a-z]*)\\.sr\\.ht(::.*)?$" section;
+              in
+              if
+                srvMatch == null # Include sections shared by all services
+                || head srvMatch == srv # Include sections for the service being configured
+              then
+                v
+              # Enable Web links and integrations between services.
+              else if tail srvMatch == [ null ] && cfg.${head srvMatch}.enable then
+                {
+                  inherit (v) origin;
+                  # mansrht crashes without it
+                  oauth-client-id = v.oauth-client-id or null;
+                }
+              # Drop sub-sections of other services
+              else
+                null
+            )
+            (
+              recursiveUpdate cfg.settings {
+                # Those paths are mounted using BindPaths= or BindReadOnlyPaths=
+                # for services needing access to them.
+                "builds.sr.ht::worker".buildlogs = "/var/log/sourcehut/buildsrht-worker";
+                "git.sr.ht".post-update-script = "/usr/bin/git.sr.ht-update-hook";
+                "git.sr.ht".repos = cfg.settings."git.sr.ht".repos;
+                # Making this a per service option despite being in a global section,
+                # so that it uses the redis-server used by the service.
+                "sr.ht".redis-host = cfg.${srv}.redis.host;
+                "sr.ht".assets = "${cfg.${srv}.package}/share/sourcehut";
+              }
+            )
+        )
+      );
+  commonServiceSettings = srv: {
+    origin = mkOption {
+      description = "URL ${srv}.sr.ht is being served at (protocol://domain)";
+      type = types.str;
+      default = "https://${srv}.${domain}";
+      defaultText = "https://${srv}.example.com";
+    };
+    debug-host = mkOption {
+      description = "Address to bind the debug server to.";
+      type = with types; nullOr str;
+      default = null;
+    };
+    debug-port = mkOption {
+      description = "Port to bind the debug server to.";
+      type = with types; nullOr str;
+      default = null;
+    };
+    connection-string = mkOption {
+      description = "SQLAlchemy connection string for the database.";
+      type = types.str;
+      default = "postgresql:///localhost?user=${srv}srht&host=/run/postgresql";
+    };
+    migrate-on-upgrade = mkEnableOption "automatic migrations on package upgrade" // {
+      default = true;
+    };
+    oauth-client-id = mkOption {
+      description = "${srv}.sr.ht's OAuth client id for meta.sr.ht.";
+      type = types.str;
+    };
+    oauth-client-secret = mkOption {
+      description = "${srv}.sr.ht's OAuth client secret for meta.sr.ht.";
+      type = types.path;
+      apply = s: "<" + toString s;
+    };
+    api-origin = mkOption {
+      description = "Origin URL for the API";
+      type = types.str;
+      default = "http://${cfg.listenAddress}:${toString (cfg.${srv}.port + 100)}";
+      defaultText = lib.literalMD ''
+        `"http://''${`[](#opt-services.sourcehut.listenAddress)`}:''${toString (`[](#opt-services.sourcehut.${srv}.port)` + 100)}"`
+      '';
+    };
+  };
+
+  # Specialized python containing all the modules
+  python = pkgs.sourcehut.python.withPackages (
+    ps: with ps; [
+      gunicorn
+      eventlet
+      # For monitoring Celery: sudo -u listssrht celery --app listssrht.process -b redis+socket:///run/redis-sourcehut/redis.sock?virtual_host=1 flower
+      flower
+      # Sourcehut services
+      srht
+      buildsrht
+      gitsrht
+      hubsrht
+      listssrht
+      mansrht
+      metasrht
+      # Not a python package
+      #pagessrht
+      pastesrht
+      todosrht
+    ]
+  );
+  mkOptionNullOrStr =
+    description:
+    mkOption {
+      description = description;
+      type = with types; nullOr str;
+      default = null;
+    };
+in
+{
+  options.services.sourcehut = {
+    enable = mkEnableOption ''
+      sourcehut - git hosting, continuous integration, mailing list, ticket tracking, wiki
+      and account management services
+    '';
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = "Address to bind to.";
+    };
+
+    python = mkOption {
+      internal = true;
+      type = types.package;
+      default = python;
+      description = ''
+        The python package to use. It should contain references to the *srht modules and also
+        gunicorn.
+      '';
+    };
+
+    minio = {
+      enable = mkEnableOption "local minio integration";
+    };
+
+    nginx = {
+      enable = mkEnableOption "local nginx integration";
+      virtualHost = mkOption {
+        type = types.attrs;
+        default = { };
+        description = "Virtual-host configuration merged with all Sourcehut's virtual-hosts.";
+      };
+    };
+
+    postfix = {
+      enable = mkEnableOption "local postfix integration";
+    };
+
+    postgresql = {
+      enable = mkEnableOption "local postgresql integration";
+    };
+
+    redis = {
+      enable = mkEnableOption "local redis integration in a dedicated redis-server";
+    };
+
+    settings = mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options."sr.ht" = {
+          global-domain = mkOption {
+            description = "Global domain name.";
+            type = types.str;
+            example = "example.com";
+          };
+          environment = mkOption {
+            description = "Values other than \"production\" adds a banner to each page.";
+            type = types.enum [
+              "development"
+              "production"
+            ];
+            default = "development";
+          };
+          network-key = mkOption {
+            description = ''
+              An absolute file path (which should be outside the Nix-store)
+              to a secret key to encrypt internal messages with. Use `srht-keygen network` to
+              generate this key. It must be consistent between all services and nodes.
+            '';
+            type = types.path;
+            apply = s: "<" + toString s;
+          };
+          owner-email = mkOption {
+            description = "Owner's email.";
+            type = types.str;
+            default = "contact@example.com";
+          };
+          owner-name = mkOption {
+            description = "Owner's name.";
+            type = types.str;
+            default = "John Doe";
+          };
+          site-blurb = mkOption {
+            description = "Blurb for your site.";
+            type = types.str;
+            default = "the hacker's forge";
+          };
+          site-info = mkOption {
+            description = "The top-level info page for your site.";
+            type = types.str;
+            default = "https://sourcehut.org";
+          };
+          service-key = mkOption {
+            description = ''
+              An absolute file path (which should be outside the Nix-store)
+              to a key used for encrypting session cookies. Use `srht-keygen service` to
+              generate the service key. This must be shared between each node of the same
+              service (e.g. git1.sr.ht and git2.sr.ht), but different services may use
+              different keys. If you configure all of your services with the same
+              config.ini, you may use the same service-key for all of them.
+            '';
+            type = types.path;
+            apply = s: "<" + toString s;
+          };
+          site-name = mkOption {
+            description = "The name of your network of sr.ht-based sites.";
+            type = types.str;
+            default = "sourcehut";
+          };
+          source-url = mkOption {
+            description = "The source code for your fork of sr.ht.";
+            type = types.str;
+            default = "https://git.sr.ht/~sircmpwn/srht";
+          };
+        };
+        options.mail = {
+          smtp-host = mkOptionNullOrStr "Outgoing SMTP host.";
+          smtp-port = mkOption {
+            description = "Outgoing SMTP port.";
+            type = with types; nullOr port;
+            default = null;
+          };
+          smtp-user = mkOptionNullOrStr "Outgoing SMTP user.";
+          smtp-password = mkOptionNullOrStr "Outgoing SMTP password.";
+          smtp-from = mkOption {
+            type = types.str;
+            description = "Outgoing SMTP FROM.";
+          };
+          error-to = mkOptionNullOrStr "Address receiving application exceptions";
+          error-from = mkOptionNullOrStr "Address sending application exceptions";
+          pgp-privkey = mkOption {
+            type = types.str;
+            description = ''
+              An absolute file path (which should be outside the Nix-store)
+              to an OpenPGP private key.
+
+              Your PGP key information (DO NOT mix up pub and priv here)
+              You must remove the password from your secret key, if present.
+              You can do this with `gpg --edit-key [key-id]`,
+              then use the `passwd` command and do not enter a new password.
+            '';
+          };
+          pgp-pubkey = mkOption {
+            type = with types; either path str;
+            description = "OpenPGP public key.";
+          };
+          pgp-key-id = mkOption {
+            type = types.str;
+            description = "OpenPGP key identifier.";
+          };
+        };
+        options.objects = {
+          s3-upstream = mkOption {
+            description = "Configure the S3-compatible object storage service.";
+            type = with types; nullOr str;
+            default = null;
+          };
+          s3-access-key = mkOption {
+            description = "Access key to the S3-compatible object storage service";
+            type = with types; nullOr str;
+            default = null;
+          };
+          s3-secret-key = mkOption {
+            description = ''
+              An absolute file path (which should be outside the Nix-store)
+              to the secret key of the S3-compatible object storage service.
+            '';
+            type = with types; nullOr path;
+            default = null;
+            apply = mapNullable (s: "<" + toString s);
+          };
+        };
+        options.webhooks = {
+          private-key = mkOption {
+            description = ''
+              An absolute file path (which should be outside the Nix-store)
+              to a base64-encoded Ed25519 key for signing webhook payloads.
+              This should be consistent for all *.sr.ht sites,
+              as this key will be used to verify signatures
+              from other sites in your network.
+              Use the `srht-keygen webhook` command to generate a key.
+            '';
+            type = types.path;
+            apply = s: "<" + toString s;
+          };
+        };
+
+        options."builds.sr.ht" = commonServiceSettings "builds" // {
+          allow-free = mkEnableOption "nonpaying users to submit builds";
+          redis = mkOption {
+            description = "The Redis connection used for the Celery worker.";
+            type = types.str;
+            default = "redis+socket:///run/redis-sourcehut-builds.sr.ht/redis.sock?virtual_host=2";
+          };
+          shell = mkOption {
+            description = ''
+              Scripts used to launch on SSH connection.
+              `/usr/bin/master-shell` on master,
+              `/usr/bin/runner-shell` on runner.
+              If master and worker are on the same system
+              set to `/usr/bin/runner-shell`.
+            '';
+            type = types.enum [
+              "/usr/bin/master-shell"
+              "/usr/bin/runner-shell"
+            ];
+            default = "/usr/bin/master-shell";
+          };
+        };
+        options."builds.sr.ht::worker" = {
+          bind-address = mkOption {
+            description = ''
+              HTTP bind address for serving local build information/monitoring.
+            '';
+            type = types.str;
+            default = "localhost:8080";
+          };
+          buildlogs = mkOption {
+            description = "Path to write build logs.";
+            type = types.str;
+            default = "/var/log/sourcehut/buildsrht-worker";
+          };
+          name = mkOption {
+            description = ''
+              Listening address and listening port
+              of the build runner (with HTTP port if not 80).
+            '';
+            type = types.str;
+            default = "localhost:5020";
+          };
+          timeout = mkOption {
+            description = ''
+              Max build duration.
+              See <https://golang.org/pkg/time/#ParseDuration>.
+            '';
+            type = types.str;
+            default = "3m";
+          };
+        };
+
+        options."git.sr.ht" = commonServiceSettings "git" // {
+          outgoing-domain = mkOption {
+            description = "Outgoing domain.";
+            type = types.str;
+            default = "https://git.localhost.localdomain";
+          };
+          post-update-script = mkOption {
+            description = ''
+              A post-update script which is installed in every git repo.
+              This setting is propagated to newer and existing repositories.
+            '';
+            type = types.path;
+            default = "${cfg.git.package}/bin/git.sr.ht-update-hook";
+            defaultText = "\${pkgs.sourcehut.gitsrht}/bin/git.sr.ht-update-hook";
+          };
+          repos = mkOption {
+            description = ''
+              Path to git repositories on disk.
+              If changing the default, you must ensure that
+              the gitsrht's user as read and write access to it.
+            '';
+            type = types.str;
+            default = "/var/lib/sourcehut/git.sr.ht/repos";
+          };
+          webhooks = mkOption {
+            description = "The Redis connection used for the webhooks worker.";
+            type = types.str;
+            default = "redis+socket:///run/redis-sourcehut-git.sr.ht/redis.sock?virtual_host=1";
+          };
+        };
+        options."git.sr.ht::api" = {
+          internal-ipnet = mkOption {
+            description = ''
+              Set of IP subnets which are permitted to utilize internal API
+              authentication. This should be limited to the subnets
+              from which your *.sr.ht services are running.
+              See [](#opt-services.sourcehut.listenAddress).
+            '';
+            type = with types; listOf str;
+            default = [
+              "127.0.0.0/8"
+              "::1/128"
+            ];
+          };
+        };
+
+        options."hub.sr.ht" = commonServiceSettings "hub" // {
+        };
+
+        options."lists.sr.ht" = commonServiceSettings "lists" // {
+          allow-new-lists = mkEnableOption "creation of new lists";
+          notify-from = mkOption {
+            description = "Outgoing email for notifications generated by users.";
+            type = types.str;
+            default = "lists-notify@localhost.localdomain";
+          };
+          posting-domain = mkOption {
+            description = "Posting domain.";
+            type = types.str;
+            default = "lists.localhost.localdomain";
+          };
+          redis = mkOption {
+            description = "The Redis connection used for the Celery worker.";
+            type = types.str;
+            default = "redis+socket:///run/redis-sourcehut-lists.sr.ht/redis.sock?virtual_host=2";
+          };
+          webhooks = mkOption {
+            description = "The Redis connection used for the webhooks worker.";
+            type = types.str;
+            default = "redis+socket:///run/redis-sourcehut-lists.sr.ht/redis.sock?virtual_host=1";
+          };
+        };
+        options."lists.sr.ht::worker" = {
+          reject-mimetypes = mkOption {
+            description = ''
+              Comma-delimited list of Content-Types to reject. Messages with Content-Types
+              included in this list are rejected. Multipart messages are always supported,
+              and each part is checked against this list.
+
+              Uses fnmatch for wildcard expansion.
+            '';
+            type = with types; listOf str;
+            default = [ "text/html" ];
+          };
+          reject-url = mkOption {
+            description = "Reject URL.";
+            type = types.str;
+            default = "https://man.sr.ht/lists.sr.ht/etiquette.md";
+          };
+          sock = mkOption {
+            description = ''
+              Path for the lmtp daemon's unix socket. Direct incoming mail to this socket.
+              Alternatively, specify IP:PORT and an SMTP server will be run instead.
+            '';
+            type = types.str;
+            default = "/tmp/lists.sr.ht-lmtp.sock";
+          };
+          sock-group = mkOption {
+            description = ''
+              The lmtp daemon will make the unix socket group-read/write
+              for users in this group.
+            '';
+            type = types.str;
+            default = "postfix";
+          };
+        };
+
+        options."man.sr.ht" = commonServiceSettings "man" // {
+        };
+
+        options."meta.sr.ht" =
+          removeAttrs (commonServiceSettings "meta") [
+            "oauth-client-id"
+            "oauth-client-secret"
+          ]
+          // {
+            webhooks = mkOption {
+              description = "The Redis connection used for the webhooks worker.";
+              type = types.str;
+              default = "redis+socket:///run/redis-sourcehut-meta.sr.ht/redis.sock?virtual_host=1";
+            };
+            welcome-emails = mkEnableOption "sending stock sourcehut welcome emails after signup";
+          };
+        options."meta.sr.ht::api" = {
+          internal-ipnet = mkOption {
+            description = ''
+              Set of IP subnets which are permitted to utilize internal API
+              authentication. This should be limited to the subnets
+              from which your *.sr.ht services are running.
+              See [](#opt-services.sourcehut.listenAddress).
+            '';
+            type = with types; listOf str;
+            default = [
+              "127.0.0.0/8"
+              "::1/128"
+            ];
+          };
+        };
+        options."meta.sr.ht::aliases" = mkOption {
+          description = "Aliases for the client IDs of commonly used OAuth clients.";
+          type = with types; attrsOf int;
+          default = { };
+          example = {
+            "git.sr.ht" = 12345;
+          };
+        };
+        options."meta.sr.ht::billing" = {
+          enabled = mkEnableOption "the billing system";
+          stripe-public-key = mkOptionNullOrStr "Public key for Stripe. Get your keys at <https://dashboard.stripe.com/account/apikeys>";
+          stripe-secret-key =
+            mkOptionNullOrStr ''
+              An absolute file path (which should be outside the Nix-store)
+              to a secret key for Stripe. Get your keys at <https://dashboard.stripe.com/account/apikeys>
+            ''
+            // {
+              apply = mapNullable (s: "<" + toString s);
+            };
+        };
+        options."meta.sr.ht::settings" = {
+          registration = mkEnableOption "public registration";
+          onboarding-redirect = mkOption {
+            description = "Where to redirect new users upon registration.";
+            type = types.str;
+            default = "https://meta.localhost.localdomain";
+          };
+          user-invites = mkOption {
+            description = ''
+              How many invites each user is issued upon registration
+              (only applicable if open registration is disabled).
+            '';
+            type = types.ints.unsigned;
+            default = 5;
+          };
+        };
+
+        options."pages.sr.ht" = commonServiceSettings "pages" // {
+          gemini-certs = mkOption {
+            description = ''
+              An absolute file path (which should be outside the Nix-store)
+              to Gemini certificates.
+            '';
+            type = with types; nullOr path;
+            default = null;
+          };
+          max-site-size = mkOption {
+            description = "Maximum size of any given site (post-gunzip), in MiB.";
+            type = types.int;
+            default = 1024;
+          };
+          user-domain = mkOption {
+            description = ''
+              Configures the user domain, if enabled.
+              All users are given \<username\>.this.domain.
+            '';
+            type = with types; nullOr str;
+            default = null;
+          };
+        };
+        options."pages.sr.ht::api" = {
+          internal-ipnet = mkOption {
+            description = ''
+              Set of IP subnets which are permitted to utilize internal API
+              authentication. This should be limited to the subnets
+              from which your *.sr.ht services are running.
+              See [](#opt-services.sourcehut.listenAddress).
+            '';
+            type = with types; listOf str;
+            default = [
+              "127.0.0.0/8"
+              "::1/128"
+            ];
+          };
+        };
+
+        options."paste.sr.ht" = commonServiceSettings "paste" // {
+        };
+
+        options."todo.sr.ht" = commonServiceSettings "todo" // {
+          notify-from = mkOption {
+            description = "Outgoing email for notifications generated by users.";
+            type = types.str;
+            default = "todo-notify@localhost.localdomain";
+          };
+          webhooks = mkOption {
+            description = "The Redis connection used for the webhooks worker.";
+            type = types.str;
+            default = "redis+socket:///run/redis-sourcehut-todo.sr.ht/redis.sock?virtual_host=1";
+          };
+        };
+        options."todo.sr.ht::mail" = {
+          posting-domain = mkOption {
+            description = "Posting domain.";
+            type = types.str;
+            default = "todo.localhost.localdomain";
+          };
+          sock = mkOption {
+            description = ''
+              Path for the lmtp daemon's unix socket. Direct incoming mail to this socket.
+              Alternatively, specify IP:PORT and an SMTP server will be run instead.
+            '';
+            type = types.str;
+            default = "/tmp/todo.sr.ht-lmtp.sock";
+          };
+          sock-group = mkOption {
+            description = ''
+              The lmtp daemon will make the unix socket group-read/write
+              for users in this group.
+            '';
+            type = types.str;
+            default = "postfix";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        The configuration for the sourcehut network.
+      '';
+    };
+
+    builds = {
+      enableWorker = mkEnableOption ''
+        worker for builds.sr.ht
+
+        ::: {.warning}
+        For smaller deployments, job runners can be installed alongside the master server
+        but even if you only build your own software, integration with other services
+        may cause you to run untrusted builds
+        (e.g. automatic testing of patches via listssrht).
+        See <https://man.sr.ht/builds.sr.ht/configuration.md#security-model>.
+        :::
+      '';
+
+      images = mkOption {
+        type = with types; attrsOf (attrsOf (attrsOf package));
+        default = { };
+        example = lib.literalExpression ''
+          (let
+                      # Pinning unstable to allow usage with flakes and limit rebuilds.
+                      pkgs_unstable = builtins.fetchGit {
+                          url = "https://github.com/NixOS/nixpkgs";
+                          rev = "ff96a0fa5635770390b184ae74debea75c3fd534";
+                          ref = "nixos-unstable";
+                      };
+                      image_from_nixpkgs = (import ("''${pkgs.sourcehut.buildsrht}/lib/images/nixos/image.nix") {
+                        pkgs = (import pkgs_unstable {});
+                      });
+                    in
+                    {
+                      nixos.unstable.x86_64 = image_from_nixpkgs;
+                    }
+                  )'';
+        description = ''
+          Images for builds.sr.ht. Each package should be distro.release.arch and point to a /nix/store/package/root.img.qcow2.
+        '';
+      };
+    };
+
+    git = {
+      gitPackage = mkPackageOption pkgs "git" {
+        example = "gitFull";
+      };
+      fcgiwrap.preforkProcess = mkOption {
+        description = "Number of fcgiwrap processes to prefork.";
+        type = types.int;
+        default = 4;
+      };
+    };
+
+    lists = {
+      process = {
+        extraArgs = mkOption {
+          type = with types; listOf str;
+          default = [
+            "--loglevel DEBUG"
+            "--pool eventlet"
+            "--without-heartbeat"
+          ];
+          description = "Extra arguments passed to the Celery responsible for processing mails.";
+        };
+        celeryConfig = mkOption {
+          type = types.lines;
+          default = "";
+          description = "Content of the `celeryconfig.py` used by the Celery of `listssrht-process`.";
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      # TODO: make configurable
+      environment.systemPackages = [ pkgs.sourcehut.coresrht ];
+
+      services.sourcehut.settings = {
+        "git.sr.ht".outgoing-domain = mkDefault "https://git.${domain}";
+        "lists.sr.ht".notify-from = mkDefault "lists-notify@${domain}";
+        "lists.sr.ht".posting-domain = mkDefault "lists.${domain}";
+        "meta.sr.ht::settings".onboarding-redirect = mkDefault "https://meta.${domain}";
+        "todo.sr.ht".notify-from = mkDefault "todo-notify@${domain}";
+        "todo.sr.ht::mail".posting-domain = mkDefault "todo.${domain}";
+      };
+    }
+    (mkIf cfg.postgresql.enable {
+      assertions = [
+        {
+          assertion = postgresql.enable;
+          message = "postgresql must be enabled and configured";
+        }
+      ];
+    })
+    (mkIf cfg.postfix.enable {
+      assertions = [
+        {
+          assertion = postfix.enable;
+          message = "postfix must be enabled and configured";
+        }
+      ];
+      # Needed for sharing the LMTP sockets with JoinsNamespaceOf=
+      systemd.services.postfix.serviceConfig.PrivateTmp = true;
+    })
+    (mkIf cfg.redis.enable {
+      services.redis.vmOverCommit = mkDefault true;
+    })
+    (mkIf cfg.nginx.enable {
+      assertions = [
+        {
+          assertion = nginx.enable;
+          message = "nginx must be enabled and configured";
+        }
+      ];
+      # For proxyPass= in virtual-hosts for Sourcehut services.
+      services.nginx.recommendedProxySettings = mkDefault true;
+    })
+    (mkIf (cfg.builds.enable || cfg.git.enable) {
+      services.openssh = {
+        # Note that sshd will continue to honor AuthorizedKeysFile.
+        authorizedKeysCommand = ''/etc/ssh/sourcehut/subdir/srht-dispatch "%u" "%h" "%t" "%k"'';
+        # srht-dispatch will setuid/setgid according to [git.sr.ht::dispatch]
+        authorizedKeysCommandUser = "root";
+        extraConfig = ''
+          PermitUserEnvironment SRHT_*
+        '';
+        startWhenNeeded = false;
+      };
+      environment.etc."ssh/sourcehut/config.ini".source =
+        settingsFormat.generate "sourcehut-dispatch-config.ini"
+          (filterAttrs (k: v: k == "git.sr.ht::dispatch") cfg.settings);
+      environment.etc."ssh/sourcehut/subdir/srht-dispatch" = {
+        # sshd_config(5): The program must be owned by root, not writable by group or others
+        mode = "0755";
+        source = pkgs.writeShellScript "srht-dispatch-wrapper" ''
+          set -e
+          set -x
+          cd /etc/ssh/sourcehut/subdir
+          ${cfg.git.package}/bin/git.sr.ht-shell "$@"
+        '';
+      };
+      systemd.tmpfiles.settings."10-sourcehut-gitsrht" = mkIf cfg.git.enable (mkMerge [
+        (builtins.listToAttrs (
+          map
+            (name: {
+              name = "/var/log/sourcehut/git.sr.ht-${name}";
+              value.f = {
+                inherit (cfg.git) user group;
+                mode = "0644";
+              };
+            })
+            [
+              "shell"
+              "update-hook"
+            ]
+        ))
+        {
+          ${cfg.settings."git.sr.ht".repos}.d = {
+            inherit (cfg.git) user group;
+            mode = "0644";
+          };
+        }
+      ]);
+      systemd.services.sshd = {
+        serviceConfig = {
+          LogsDirectory = "sourcehut";
+          BindReadOnlyPaths =
+            # Note that those /usr/bin/* paths are hardcoded in multiple places in *.sr.ht,
+            # for instance to get the user from the [git.sr.ht::dispatch] settings.
+            # Using this has the side effect of creating empty files in /usr/bin/
+            optionals cfg.builds.enable [
+              "${pkgs.writeShellScript "buildsrht-keys-wrapper" ''
+                set -e
+                cd /run/sourcehut/buildsrht/subdir
+                exec -a "$0" ${cfg.builds.package}/bin/builds.sr.ht-keys "$@"
+              ''}:/usr/bin/buildsrht-keys"
+              "${cfg.builds.package}/bin/master-shell:/usr/bin/master-shell"
+              "${cfg.builds.package}/bin/runner-shell:/usr/bin/runner-shell"
+            ]
+            ++ optionals cfg.git.enable [
+              "${pkgs.writeShellScript "gitsrht-shell-wrapper" ''
+                set -e
+                cd /run/sourcehut/git.sr.ht/subdir
+                export PATH="${cfg.git.gitPackage}/bin:$PATH"
+                export SRHT_CONFIG=/run/sourcehut/git.sr.ht/config.ini
+                exec -a "$0" ${cfg.git.package}/bin/git.sr.ht-shell "$@"
+              ''}:/usr/bin/git.sr.ht-shell"
+              "${pkgs.writeShellScript "gitsrht-update-hook" ''
+                set -e
+                export SRHT_CONFIG=/run/sourcehut/git.sr.ht/config.ini
+                # hooks/post-update calls /usr/bin/gitsrht-update-hook as hooks/stage-3
+                # but this wrapper being a bash script, it overrides $0 with /usr/bin/gitsrht-update-hook
+                # hence this hack to put hooks/stage-3 back into gitsrht-update-hook's $0
+                if test "''${STAGE3:+set}"
+                then
+                  exec -a hooks/stage-3 ${cfg.git.package}/bin/git.sr.ht-update-hook "$@"
+                else
+                  export STAGE3=set
+                  exec -a "$0" ${cfg.git.package}/bin/git.sr.ht-update-hook "$@"
+                fi
+              ''}:/usr/bin/git.sr.ht-update-hook"
+            ];
+        };
+      };
+    })
+  ]);
+
+  imports = [
+
+    (import ./service.nix "builds" {
+      inherit configIniOfService;
+      pkgname = "buildsrht";
+      port = 5002;
+      extraServices."build.sr.ht-api" = {
+        serviceConfig.Restart = "always";
+        serviceConfig.RestartSec = "5s";
+        serviceConfig.ExecStart = "${cfg.builds.package}/bin/builds.sr.ht-api -b ${cfg.listenAddress}:${
+          toString (cfg.builds.port + 100)
+        }";
+      };
+      # TODO: a celery worker on the master and worker are apparently needed
+      extraServices."build.sr.ht-worker" =
+        let
+          qemuPackage = pkgs.qemu_kvm;
+          serviceName = "buildsrht-worker";
+          statePath = "/var/lib/sourcehut/${serviceName}";
+        in
+        mkIf cfg.builds.enableWorker {
+          path = [
+            pkgs.openssh
+            pkgs.docker
+          ];
+          preStart = ''
+            set -x
+            if test -z "$(docker images -q qemu:latest 2>/dev/null)" \
+            || test "$(cat ${statePath}/docker-image-qemu)" != "${qemuPackage.version}"
+            then
+              # Create and import qemu:latest image for docker
+              ${
+                pkgs.dockerTools.streamLayeredImage {
+                  name = "qemu";
+                  tag = "latest";
+                  contents = [ qemuPackage ];
+                }
+              } | docker load
+              # Mark down current package version
+              echo '${qemuPackage.version}' >${statePath}/docker-image-qemu
+            fi
+          '';
+          serviceConfig = {
+            ExecStart = "${cfg.builds.package}/bin/builds.sr.ht-worker";
+            BindPaths = [ cfg.settings."builds.sr.ht::worker".buildlogs ];
+            LogsDirectory = [ "sourcehut/${serviceName}" ];
+            RuntimeDirectory = [ "sourcehut/${serviceName}/subdir" ];
+            StateDirectory = [ "sourcehut/${serviceName}" ];
+            TimeoutStartSec = "1800s";
+            # buildsrht-worker looks up ../config.ini
+            WorkingDirectory = "-" + "/run/sourcehut/${serviceName}/subdir";
+          };
+        };
+      extraConfig =
+        let
+          image_dirs = flatten (
+            mapAttrsToList (
+              distro: revs:
+              mapAttrsToList (
+                rev: archs:
+                mapAttrsToList (
+                  arch: image:
+                  pkgs.runCommand "buildsrht-images" { } ''
+                    mkdir -p $out/${distro}/${rev}/${arch}
+                    ln -s ${image}/*.qcow2 $out/${distro}/${rev}/${arch}/root.img.qcow2
+                  ''
+                ) archs
+              ) revs
+            ) cfg.builds.images
+          );
+          image_dir_pre = pkgs.symlinkJoin {
+            name = "buildsrht-worker-images-pre";
+            paths = image_dirs;
+          };
+          image_dir = pkgs.runCommand "buildsrht-worker-images" { } ''
+            mkdir -p $out/images
+            cp -Lr ${image_dir_pre}/* $out/images
+          '';
+        in
+        mkMerge [
+          {
+            users.users.${cfg.builds.user}.shell = pkgs.bash;
+
+            virtualisation.docker.enable = true;
+
+            services.sourcehut.settings = mkMerge [
+              {
+                # Note that git.sr.ht::dispatch is not a typo,
+                # gitsrht-dispatch always use this section
+                "git.sr.ht::dispatch"."/usr/bin/builds.sr.ht-keys" =
+                  mkDefault "${cfg.builds.user}:${cfg.builds.group}";
+              }
+              (mkIf cfg.builds.enableWorker {
+                "builds.sr.ht::worker".shell = "/usr/bin/runner-shell";
+                "builds.sr.ht::worker".images = mkDefault "${image_dir}/images";
+                "builds.sr.ht::worker".controlcmd = mkDefault "${image_dir}/images/control";
+              })
+            ];
+          }
+          (mkIf cfg.builds.enableWorker {
+            users.groups = {
+              docker.members = [ cfg.builds.user ];
+            };
+          })
+          (mkIf (cfg.builds.enableWorker && cfg.nginx.enable) {
+            # Allow nginx access to buildlogs
+            users.users.${nginx.user}.extraGroups = [ cfg.builds.group ];
+            systemd.services.nginx = {
+              serviceConfig.BindReadOnlyPaths = [ cfg.settings."builds.sr.ht::worker".buildlogs ];
+            };
+            services.nginx.virtualHosts."logs.${domain}" = mkMerge [
+              {
+                locations."/logs/".alias = cfg.settings."builds.sr.ht::worker".buildlogs + "/";
+              }
+              cfg.nginx.virtualHost
+            ];
+          })
+        ];
+    })
+
+    (import ./service.nix "git" (
+      let
+        baseService = {
+          path = [ cfg.git.gitPackage ];
+          serviceConfig.BindPaths = [
+            "${cfg.settings."git.sr.ht".repos}:/var/lib/sourcehut/git.sr.ht/repos"
+          ];
+        };
+      in
+      {
+        inherit configIniOfService;
+        mainService = mkMerge [
+          baseService
+          {
+            serviceConfig.StateDirectory = [
+              "sourcehut/git.sr.ht"
+              "sourcehut/git.sr.ht/repos"
+            ];
+            preStart = mkIf (versionOlder config.system.stateVersion "22.05") (mkBefore ''
+              # Fix Git hooks of repositories pre-dating https://github.com/NixOS/nixpkgs/pull/133984
+              (
+              set +f
+              shopt -s nullglob
+              for h in /var/lib/sourcehut/git.sr.ht/repos/~*/*/hooks/{pre-receive,update,post-update}
+              do ln -fnsv /usr/bin/git.sr.ht-update-hook "$h"; done
+              )
+            '');
+          }
+        ];
+        port = 5001;
+        webhooks = true;
+        extraTimers."git.sr.ht-periodic" = {
+          service = baseService;
+          timerConfig.OnCalendar = [ "*:0/20" ];
+        };
+        extraConfig = mkMerge [
+          {
+            # https://stackoverflow.com/questions/22314298/git-push-results-in-fatal-protocol-error-bad-line-length-character-this
+            # Probably could use gitsrht-shell if output is restricted to just parameters...
+            users.users.${cfg.git.user}.shell = pkgs.bash;
+            services.sourcehut.settings = {
+              "git.sr.ht::dispatch"."/usr/bin/git.sr.ht-shell" = mkDefault "${cfg.git.user}:${cfg.git.group}";
+            };
+            systemd.services.sshd = baseService;
+          }
+          (mkIf cfg.nginx.enable {
+            services.nginx.virtualHosts."git.${domain}" = {
+              locations."/authorize" = {
+                proxyPass = "http://${cfg.listenAddress}:${toString cfg.git.port}";
+                extraConfig = ''
+                  proxy_pass_request_body off;
+                  proxy_set_header Content-Length "";
+                  proxy_set_header X-Original-URI $request_uri;
+                '';
+              };
+              locations."~ ^/([^/]+)/([^/]+)/(HEAD|info/refs|objects/info/.*|git-upload-pack).*$" = {
+                root = "/var/lib/sourcehut/git.sr.ht/repos";
+                fastcgiParams = {
+                  GIT_HTTP_EXPORT_ALL = "";
+                  GIT_PROJECT_ROOT = "$document_root";
+                  PATH_INFO = "$uri";
+                  SCRIPT_FILENAME = "${cfg.git.gitPackage}/bin/git-http-backend";
+                };
+                extraConfig = ''
+                  auth_request /authorize;
+                  fastcgi_read_timeout 500s;
+                  fastcgi_pass unix:/run/git.sr.ht-fcgiwrap.sock;
+                  gzip off;
+                '';
+              };
+            };
+            systemd.sockets."git.sr.ht-fcgiwrap" = {
+              before = [ "nginx.service" ];
+              wantedBy = [
+                "sockets.target"
+                "git.sr.ht.service"
+              ];
+              # This path remains accessible to nginx.service, which has no RootDirectory=
+              socketConfig.ListenStream = "/run/git.sr.ht-fcgiwrap.sock";
+              socketConfig.SocketUser = nginx.user;
+              socketConfig.SocketMode = "600";
+            };
+          })
+        ];
+        extraServices."git.sr.ht-api".serviceConfig = {
+          Restart = "always";
+          RestartSec = "5s";
+          ExecStart = "${cfg.git.package}/bin/git.sr.ht-api -b ${cfg.listenAddress}:${toString (cfg.git.port + 100)}";
+          BindPaths = [ "${cfg.settings."git.sr.ht".repos}:/var/lib/sourcehut/git.sr.ht/repos" ];
+        };
+        extraServices."git.sr.ht-fcgiwrap" = mkIf cfg.nginx.enable {
+          serviceConfig = {
+            # Socket is passed by gitsrht-fcgiwrap.socket
+            ExecStart = "${pkgs.fcgiwrap}/bin/fcgiwrap -c ${toString cfg.git.fcgiwrap.preforkProcess}";
+            # No need for config.ini
+            ExecStartPre = mkForce [ ];
+            # FIXME: Fails to start with dynamic user
+            # User = null;
+            # DynamicUser = true;
+            BindReadOnlyPaths = [ "${cfg.settings."git.sr.ht".repos}:/var/lib/sourcehut/git.sr.ht/repos" ];
+            IPAddressDeny = "any";
+            InaccessiblePaths = [
+              "-+/run/postgresql"
+              "-+/run/redis-sourcehut"
+            ];
+            PrivateNetwork = true;
+            RestrictAddressFamilies = mkForce [ "none" ];
+            SystemCallFilter = mkForce [
+              "@system-service"
+              "~@aio"
+              "~@keyring"
+              "~@memlock"
+              "~@privileged"
+              "~@resources"
+              "~@setuid"
+              # @timer is needed for alarm()
+            ];
+          };
+        };
+      }
+    ))
+
+    (import ./service.nix "hub" {
+      inherit configIniOfService;
+      port = 5014;
+      extraServices."hub.sr.ht-api" = {
+        serviceConfig.Restart = "always";
+        serviceConfig.RestartSec = "5s";
+        serviceConfig.ExecStart = "${cfg.hub.package}/bin/hub.sr.ht-api -b ${cfg.listenAddress}:${toString (cfg.hub.port + 100)}";
+      };
+      extraConfig = {
+        services.nginx = mkIf cfg.nginx.enable {
+          virtualHosts."hub.${domain}" = mkMerge [
+            {
+              serverAliases = [ domain ];
+            }
+            cfg.nginx.virtualHost
+          ];
+        };
+      };
+    })
+
+    (import ./service.nix "lists" (
+      let
+        srvsrht = "listssrht";
+      in
+      {
+        inherit configIniOfService;
+        port = 5006;
+        webhooks = true;
+        extraServices."lists.sr.ht-api" = {
+          serviceConfig.Restart = "always";
+          serviceConfig.RestartSec = "5s";
+          serviceConfig.ExecStart = "${cfg.lists.package}/bin/lists.sr.ht-api -b ${cfg.listenAddress}:${
+            toString (cfg.lists.port + 100)
+          }";
+        };
+        extraServices."lists.sr.ht-ingress" = {
+          wants = [ "postfix.service" ];
+          unitConfig.JoinsNamespaceOf = optional cfg.postfix.enable "postfix.service";
+          serviceConfig.ExecStart = "${cfg.lists.package}/bin/lists.sr.ht-ingress";
+          # Avoid crashing: os.chown(sock, os.getuid(), sock_gid)
+          serviceConfig.PrivateUsers = mkForce false;
+        };
+        # Dequeue the mails from Redis and dispatch them
+        extraServices."lists.sr.ht-process" = {
+          serviceConfig = {
+            preStart = ''
+              cp ${pkgs.writeText "${srvsrht}-webhooks-celeryconfig.py" cfg.lists.process.celeryConfig} \
+                 /run/sourcehut/${srvsrht}-webhooks/celeryconfig.py
+            '';
+            ExecStart =
+              "${cfg.python}/bin/celery --app listssrht.process worker --hostname listssrht-process@%%h "
+              + concatStringsSep " " cfg.lists.process.extraArgs;
+            # Avoid crashing: os.getloadavg()
+            ProcSubset = mkForce "all";
+          };
+        };
+        extraConfig = mkIf cfg.postfix.enable {
+          users.groups.${postfix.group}.members = [ cfg.lists.user ];
+          services.sourcehut.settings."lists.sr.ht::mail".sock-group = postfix.group;
+          services.postfix = {
+            destination = [ "lists.${domain}" ];
+            # FIXME: an accurate recipient list should be queried
+            # from the lists.sr.ht PostgreSQL database to avoid backscattering.
+            # But usernames are unfortunately not in that database but in meta.sr.ht.
+            # Note that two syntaxes are allowed:
+            # - ~username/list-name@lists.${domain}
+            # - u.username.list-name@lists.${domain}
+            localRecipients = [ "@lists.${domain}" ];
+            transport = ''
+              lists.${domain} lmtp:unix:${cfg.settings."lists.sr.ht::worker".sock}
+            '';
+          };
+        };
+      }
+    ))
+
+    (import ./service.nix "man" {
+      inherit configIniOfService;
+      port = 5004;
+      extraServices."man.sr.ht-api" = {
+        serviceConfig.Restart = "always";
+        serviceConfig.RestartSec = "5s";
+        serviceConfig.ExecStart = "${cfg.man.package}/bin/man.sr.ht-api -b ${cfg.listenAddress}:${toString (cfg.man.port + 100)}";
+      };
+    })
+
+    (import ./service.nix "meta" {
+      inherit configIniOfService;
+      port = 5000;
+      webhooks = true;
+      extraTimers.metasrht-daily.timerConfig = {
+        OnCalendar = [ "daily" ];
+        AccuracySec = "1h";
+      };
+      extraServices."meta.sr.ht-api" = {
+        serviceConfig.Restart = "always";
+        serviceConfig.RestartSec = "5s";
+        preStart =
+          "set -x\n"
+          + concatStringsSep "\n\n" (
+            attrValues (
+              mapAttrs (
+                k: s:
+                let
+                  srvMatch = builtins.match "^([a-z]*)\\.sr\\.ht$" k;
+                  srv = head srvMatch;
+                in
+                # Configure client(s) as "preauthorized"
+                optionalString (srvMatch != null && cfg.${srv}.enable && ((s.oauth-client-id or null) != null)) ''
+                  # Configure ${srv}'s OAuth client as "preauthorized"
+                  ${postgresql.package}/bin/psql '${cfg.settings."meta.sr.ht".connection-string}' \
+                    -c "UPDATE oauthclient SET preauthorized = true WHERE client_id = '${s.oauth-client-id}'"
+                ''
+              ) cfg.settings
+            )
+          );
+        serviceConfig.ExecStart = "${cfg.meta.package}/bin/meta.sr.ht-api -b ${cfg.listenAddress}:${toString (cfg.meta.port + 100)}";
+      };
+      extraConfig = {
+        assertions = [
+          {
+            assertion =
+              let
+                s = cfg.settings."meta.sr.ht::billing";
+              in
+              s.enabled == "yes" -> (s.stripe-public-key != null && s.stripe-secret-key != null);
+            message = "If meta.sr.ht::billing is enabled, the keys must be defined.";
+          }
+        ];
+        environment.systemPackages = optional cfg.meta.enable (
+          pkgs.writeShellScriptBin "meta.sr.ht-manageuser" ''
+            set -eux
+            if test "$(${pkgs.coreutils}/bin/id -n -u)" != '${cfg.meta.user}'
+            then exec sudo -u '${cfg.meta.user}' "$0" "$@"
+            else
+              # In order to load config.ini
+              if cd /run/sourcehut/meta.sr.ht
+              then exec ${cfg.meta.package}/bin/meta.sr.ht-manageuser "$@"
+              else cat <<EOF
+                Please run: sudo systemctl start metasrht
+            EOF
+                exit 1
+              fi
+            fi
+          ''
+        );
+      };
+    })
+
+    (import ./service.nix "pages" {
+      inherit configIniOfService;
+      port = 5112;
+      mainService =
+        let
+          package = cfg.pages.package;
+          srvsrht = "pagessrht";
+          version = package.version;
+          stateDir = "/var/lib/sourcehut/${srvsrht}";
+          iniKey = "pages.sr.ht";
+        in
+        {
+          preStart = mkBefore ''
+            set -x
+            # Use the /run/sourcehut/${srvsrht}/config.ini
+            # installed by a previous ExecStartPre= in baseService
+            cd /run/sourcehut/${srvsrht}
+
+            if test ! -e ${stateDir}/db; then
+              ${postgresql.package}/bin/psql '${
+                cfg.settings.${iniKey}.connection-string
+              }' -f ${cfg.pages.package}/share/sql/schema.sql
+              echo ${version} >${stateDir}/db
+            fi
+
+            ${optionalString cfg.settings.${iniKey}.migrate-on-upgrade ''
+              # Just try all the migrations because they're not linked to the version
+              for sql in ${package}/share/sql/migrations/*.sql; do
+                ${postgresql.package}/bin/psql '${cfg.settings.${iniKey}.connection-string}' -f "$sql" || true
+              done
+            ''}
+
+            # Disable webhook
+            touch ${stateDir}/webhook
+          '';
+          serviceConfig = {
+            ExecStart = mkForce "${cfg.pages.package}/bin/pages.sr.ht -b ${cfg.listenAddress}:${toString cfg.pages.port}";
+          };
+        };
+    })
+
+    (import ./service.nix "paste" {
+      inherit configIniOfService;
+      port = 5011;
+      extraServices."paste.sr.ht-api" = {
+        serviceConfig.Restart = "always";
+        serviceConfig.RestartSec = "5s";
+        serviceConfig.ExecStart = "${cfg.paste.package}/bin/paste.sr.ht-api -b ${cfg.listenAddress}:${
+          toString (cfg.paste.port + 100)
+        }";
+      };
+    })
+
+    (import ./service.nix "todo" {
+      inherit configIniOfService;
+      port = 5003;
+      webhooks = true;
+      extraServices."todo.sr.ht-api" = {
+        serviceConfig.Restart = "always";
+        serviceConfig.RestartSec = "5s";
+        serviceConfig.ExecStart = "${cfg.todo.package}/bin/todo.sr.ht-api -b ${cfg.listenAddress}:${toString (cfg.todo.port + 100)}";
+      };
+      extraServices."todo.sr.ht-lmtp" = {
+        wants = [ "postfix.service" ];
+        unitConfig.JoinsNamespaceOf = optional cfg.postfix.enable "postfix.service";
+        serviceConfig.ExecStart = "${cfg.todo.package}/bin/todo.sr.ht-lmtp";
+        # Avoid crashing: os.chown(sock, os.getuid(), sock_gid)
+        serviceConfig.PrivateUsers = mkForce false;
+      };
+      extraConfig = mkIf cfg.postfix.enable {
+        users.groups.${postfix.group}.members = [ cfg.todo.user ];
+        services.sourcehut.settings."todo.sr.ht::mail".sock-group = postfix.group;
+        services.postfix = {
+          destination = [ "todo.${domain}" ];
+          # FIXME: an accurate recipient list should be queried
+          # from the todo.sr.ht PostgreSQL database to avoid backscattering.
+          # But usernames are unfortunately not in that database but in meta.sr.ht.
+          # Note that two syntaxes are allowed:
+          # - ~username/tracker-name@todo.${domain}
+          # - u.username.tracker-name@todo.${domain}
+          localRecipients = [ "@todo.${domain}" ];
+          transport = ''
+            todo.${domain} lmtp:unix:${cfg.settings."todo.sr.ht::mail".sock}
+          '';
+        };
+      };
+    })
+
+    (mkRenamedOptionModule
+      [ "services" "sourcehut" "originBase" ]
+      [ "services" "sourcehut" "settings" "sr.ht" "global-domain" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "sourcehut" "address" ]
+      [ "services" "sourcehut" "listenAddress" ]
+    )
+
+    (mkRemovedOptionModule [ "services" "sourcehut" "dispatch" ] ''
+      dispatch is deprecated. See https://sourcehut.org/blog/2022-08-01-dispatch-deprecation-plans/
+      for more information.
+    '')
+
+    (mkRemovedOptionModule [ "services" "sourcehut" "services" ] ''
+      This option was removed in favor of individual <service>.enable flags.
+    '')
+
+    (mkRemovedOptionModule [ "services" "sourcehut" "hg" ] ''
+      hg.sr.ht has been removed as the upstream repository is abandoned.
+    '')
+  ];
+
+  meta.doc = ./default.md;
+  meta.maintainers = [ ];
+}
diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
new file mode 100644
index 000000000000..6c118be8d791
--- /dev/null
+++ b/nixos/modules/services/misc/sourcehut/service.nix
@@ -0,0 +1,497 @@
+srv:
+{
+  configIniOfService,
+  pkgname ? "${srv}srht", # Because "buildsrht" does not follow that pattern (missing an "s").
+  srvsrht ? "${srv}.sr.ht",
+  iniKey ? "${srv}.sr.ht",
+  webhooks ? false,
+  extraTimers ? { },
+  mainService ? { },
+  extraServices ? { },
+  extraConfig ? { },
+  port,
+}:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) types;
+  inherit (lib.attrsets) mapAttrs optionalAttrs;
+  inherit (lib.lists) optional;
+  inherit (lib.modules)
+    mkBefore
+    mkDefault
+    mkForce
+    mkIf
+    mkMerge
+    ;
+  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
+  inherit (lib.strings) concatStringsSep hasSuffix optionalString;
+  inherit (config.services) postgresql;
+  redis = config.services.redis.servers."sourcehut-${srvsrht}";
+  inherit (config.users) users;
+  cfg = config.services.sourcehut;
+  configIni = configIniOfService srv;
+  srvCfg = cfg.${srv};
+  baseService =
+    serviceName:
+    {
+      allowStripe ? false,
+    }:
+    extraService:
+    let
+      runDir = "/run/sourcehut/${serviceName}";
+      rootDir = "/run/sourcehut/chroots/${serviceName}";
+    in
+    mkMerge [
+      extraService
+      {
+        after = [
+          "network.target"
+        ]
+        ++ optional cfg.postgresql.enable "postgresql.target"
+        ++ optional cfg.redis.enable "redis-sourcehut-${srvsrht}.service";
+        requires =
+          optional cfg.postgresql.enable "postgresql.target"
+          ++ optional cfg.redis.enable "redis-sourcehut-${srvsrht}.service";
+        path = [ pkgs.gawk ];
+        environment.HOME = runDir;
+        serviceConfig = {
+          User = mkDefault srvCfg.user;
+          Group = mkDefault srvCfg.group;
+          RuntimeDirectory = [
+            "sourcehut/${serviceName}"
+            # Used by *srht-keys which reads ../config.ini
+            "sourcehut/${serviceName}/subdir"
+            "sourcehut/chroots/${serviceName}"
+          ];
+          RuntimeDirectoryMode = "2750";
+          # No need for the chroot path once inside the chroot
+          InaccessiblePaths = [ "-+${rootDir}" ];
+          # g+rx is for group members (eg. fcgiwrap or nginx)
+          # to read Git repositories, buildlogs, etc.
+          # o+x is for intermediate directories created by BindPaths= and like,
+          # as they're owned by root:root.
+          UMask = "0026";
+          RootDirectory = rootDir;
+          RootDirectoryStartOnly = true;
+          PrivateTmp = true;
+          MountAPIVFS = true;
+          # config.ini is looked up in there, before /etc/srht/config.ini
+          # Note that it fails to be set in ExecStartPre=
+          WorkingDirectory = mkDefault ("-" + runDir);
+          BindReadOnlyPaths = [
+            builtins.storeDir
+            "/etc"
+            "/run/booted-system"
+            "/run/current-system"
+            "/run/systemd"
+          ]
+          ++ optional cfg.postgresql.enable "/run/postgresql"
+          ++ optional cfg.redis.enable "/run/redis-sourcehut-${srvsrht}";
+          # LoadCredential= are unfortunately not available in ExecStartPre=
+          # Hence this one is run as root (the +) with RootDirectoryStartOnly=
+          # to reach credentials wherever they are.
+          # Note that each systemd service gets its own ${runDir}/config.ini file.
+          ExecStartPre = mkBefore [
+            (
+              "+"
+              + pkgs.writeShellScript "${serviceName}-credentials" ''
+                set -x
+                # Replace values beginning with a '<' by the content of the file whose name is after.
+                gawk '{ if (match($0,/^([^=]+=)<(.+)/,m)) { getline f < m[2]; print m[1] f } else print $0 }' ${configIni} |
+                ${optionalString (!allowStripe) "gawk '!/^stripe-secret-key=/' |"}
+                install -o ${srvCfg.user} -g root -m 400 /dev/stdin ${runDir}/config.ini
+              ''
+            )
+          ];
+          # The following options are only for optimizing:
+          # systemd-analyze security
+          AmbientCapabilities = "";
+          CapabilityBoundingSet = "";
+          # ProtectClock= adds DeviceAllow=char-rtc r
+          DeviceAllow = "";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateMounts = true;
+          PrivateNetwork = mkDefault false;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          #SocketBindAllow = [ "tcp:${toString srvCfg.port}" "tcp:${toString srvCfg.prometheusPort}" ];
+          #SocketBindDeny = "any";
+          SystemCallFilter = [
+            "@system-service"
+            "~@aio"
+            "~@keyring"
+            "~@memlock"
+            "~@privileged"
+            "~@timer"
+            "@chown"
+            "@setuid"
+          ];
+          SystemCallArchitectures = "native";
+        };
+      }
+    ];
+in
+{
+  options.services.sourcehut.${srv} = {
+    enable = mkEnableOption "${srv} service";
+
+    package = mkPackageOption pkgs [ "sourcehut" pkgname ] { };
+
+    user = mkOption {
+      type = types.str;
+      default = srvsrht;
+      description = ''
+        User for ${srv}.sr.ht.
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = srvsrht;
+      description = ''
+        Group for ${srv}.sr.ht.
+        Membership grants access to the Git repositories by default,
+        but not to the config.ini file (where secrets are).
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = port;
+      description = ''
+        Port on which the "${srv}" backend should listen.
+      '';
+    };
+
+    redis = {
+      host = mkOption {
+        type = types.str;
+        default = "unix:///run/redis-sourcehut-${srvsrht}/redis.sock?db=0";
+        example = "redis://shared.wireguard:6379/0";
+        description = ''
+          The redis host URL. This is used for caching and temporary storage, and must
+          be shared between nodes (e.g. git1.sr.ht and git2.sr.ht), but need not be
+          shared between services. It may be shared between services, however, with no
+          ill effect, if this better suits your infrastructure.
+        '';
+      };
+    };
+
+    postgresql = {
+      database = mkOption {
+        type = types.str;
+        default = "${srv}.sr.ht";
+        description = ''
+          PostgreSQL database name for the ${srv}.sr.ht service,
+          used if [](#opt-services.sourcehut.postgresql.enable) is `true`.
+        '';
+      };
+    };
+
+    gunicorn = {
+      extraArgs = mkOption {
+        type = with types; listOf str;
+        default = [
+          "--timeout 120"
+          "--workers 1"
+          "--log-level=info"
+        ];
+        description = "Extra arguments passed to Gunicorn.";
+      };
+    };
+  }
+  // optionalAttrs webhooks {
+    webhooks = {
+      extraArgs = mkOption {
+        type = with types; listOf str;
+        default = [
+          "--loglevel DEBUG"
+          "--pool eventlet"
+          "--without-heartbeat"
+        ];
+        description = "Extra arguments passed to the Celery responsible for webhooks.";
+      };
+      celeryConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Content of the `celeryconfig.py` used by the Celery responsible for webhooks.";
+      };
+    };
+  };
+
+  config = lib.mkIf (cfg.enable && srvCfg.enable) (mkMerge [
+    extraConfig
+    {
+      users = {
+        users = {
+          "${srvCfg.user}" = {
+            isSystemUser = true;
+            group = mkDefault srvCfg.group;
+            description = mkDefault "sourcehut user for ${srv}.sr.ht";
+          };
+        };
+        groups = {
+          "${srvCfg.group}" = { };
+        }
+        //
+          optionalAttrs
+            (cfg.postgresql.enable && hasSuffix "0" (postgresql.settings.unix_socket_permissions or ""))
+            {
+              "postgres".members = [ srvCfg.user ];
+            }
+        // optionalAttrs (cfg.redis.enable && hasSuffix "0" (redis.settings.unixsocketperm or "")) {
+          "redis-sourcehut-${srvsrht}".members = [ srvCfg.user ];
+        };
+      };
+
+      services.nginx = mkIf cfg.nginx.enable {
+        virtualHosts."${srv}.${cfg.settings."sr.ht".global-domain}" = mkMerge [
+          {
+            forceSSL = mkDefault true;
+            locations."/".proxyPass = "http://${cfg.listenAddress}:${toString srvCfg.port}";
+            locations."/static" = {
+              root = "${srvCfg.package}/${pkgs.sourcehut.python.sitePackages}/${srvsrht}";
+              extraConfig = mkDefault ''
+                expires 30d;
+              '';
+            };
+            locations."/query" = mkIf (cfg.settings.${iniKey} ? api-origin) {
+              proxyPass = cfg.settings.${iniKey}.api-origin;
+              extraConfig = ''
+                add_header 'Access-Control-Allow-Origin' '*';
+                add_header 'Access-Control-Allow-Methods' 'GET, POST, OPTIONS';
+                add_header 'Access-Control-Allow-Headers' 'User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type,Range';
+
+                if ($request_method = 'OPTIONS') {
+                  add_header 'Access-Control-Max-Age' 1728000;
+                  add_header 'Content-Type' 'text/plain; charset=utf-8';
+                  add_header 'Content-Length' 0;
+                  return 204;
+                }
+
+                add_header 'Access-Control-Expose-Headers' 'Content-Length,Content-Range';
+              '';
+            };
+          }
+          cfg.nginx.virtualHost
+        ];
+      };
+
+      services.postgresql = mkIf cfg.postgresql.enable {
+        authentication = ''
+          local ${srvCfg.postgresql.database} ${srvCfg.user} trust
+        '';
+        ensureDatabases = [ srvCfg.postgresql.database ];
+        ensureUsers = map (name: {
+          inherit name;
+          # We don't use it because we have a special default database name with dots.
+          # TODO(for maintainers of sourcehut): migrate away from custom preStart script.
+          ensureDBOwnership = false;
+        }) [ srvCfg.user ];
+      };
+
+      services.sourcehut.settings = mkMerge [
+        {
+          "${srv}.sr.ht".origin = mkDefault "https://${srv}.${cfg.settings."sr.ht".global-domain}";
+        }
+
+        (mkIf cfg.postgresql.enable {
+          "${srv}.sr.ht".connection-string =
+            mkDefault "postgresql:///${srvCfg.postgresql.database}?user=${srvCfg.user}&host=/run/postgresql";
+        })
+      ];
+
+      services.redis.servers."sourcehut-${srvsrht}" = mkIf cfg.redis.enable {
+        enable = true;
+        databases = 3;
+        syslog = true;
+        # TODO: set a more informed value
+        save = mkDefault [
+          [
+            1800
+            10
+          ]
+          [
+            300
+            100
+          ]
+        ];
+        settings = {
+          # TODO: set a more informed value
+          maxmemory = "128MB";
+          maxmemory-policy = "volatile-ttl";
+        };
+      };
+
+      systemd.services = mkMerge [
+        {
+          "${srvsrht}" = baseService srvsrht { allowStripe = srv == "meta"; } (mkMerge [
+            {
+              description = "sourcehut ${srv}.sr.ht website service";
+              before = optional cfg.nginx.enable "nginx.service";
+              wants = optional cfg.nginx.enable "nginx.service";
+              wantedBy = [ "multi-user.target" ];
+              path = optional cfg.postgresql.enable postgresql.package;
+              # Beware: change in credentials' content will not trigger restart.
+              restartTriggers = [ configIni ];
+              serviceConfig = {
+                Type = "simple";
+                Restart = mkDefault "always";
+                #RestartSec = mkDefault "2min";
+                StateDirectory = [ "sourcehut/${srvsrht}" ];
+                StateDirectoryMode = "2750";
+                ExecStart =
+                  "${cfg.python}/bin/gunicorn ${pkgname}.app:app --name ${srvsrht} --bind ${cfg.listenAddress}:${toString srvCfg.port} "
+                  + concatStringsSep " " srvCfg.gunicorn.extraArgs;
+              };
+              preStart =
+                let
+                  package = srvCfg.package;
+                  version = package.version;
+                  stateDir = "/var/lib/sourcehut/${srvsrht}";
+                in
+                mkBefore ''
+                  set -x
+                  # Use the /run/sourcehut/${srvsrht}/config.ini
+                  # installed by a previous ExecStartPre= in baseService
+                  cd /run/sourcehut/${srvsrht}
+
+                  if test ! -e ${stateDir}/db; then
+                    # Setup the initial database.
+                    # Note that it stamps the alembic head afterward
+                    ${postgresql.package}/bin/psql -d ${srvsrht} -f ${package}/share/sourcehut/${srvsrht}-schema.sql
+                    echo ${version} >${stateDir}/db
+                  fi
+
+                  ${optionalString cfg.settings.${iniKey}.migrate-on-upgrade ''
+                    if [ "$(cat ${stateDir}/db)" != "${version}" ]; then
+                      # Manage schema migrations using alembic
+                      ${package}/bin/${srvsrht}-migrate -a upgrade head
+                      echo ${version} >${stateDir}/db
+                    fi
+                  ''}
+
+                  # Update copy of each users' profile to the latest
+                  # See https://lists.sr.ht/~sircmpwn/sr.ht-admins/<20190302181207.GA13778%40cirno.my.domain>
+                  if test ! -e ${stateDir}/webhook; then
+                    # Update ${iniKey}'s users' profile copy to the latest
+                    ${cfg.python}/bin/sr.ht-update-profiles ${iniKey}
+                    touch ${stateDir}/webhook
+                  fi
+                '';
+            }
+            mainService
+          ]);
+        }
+
+        (mkIf webhooks {
+          "${srvsrht}-webhooks" = baseService "${srvsrht}-webhooks" { } {
+            description = "sourcehut ${srv}.sr.ht webhooks service";
+            after = [ "${srvsrht}.service" ];
+            wantedBy = [ "${srvsrht}.service" ];
+            partOf = [ "${srvsrht}.service" ];
+            preStart = ''
+              cp ${pkgs.writeText "${srvsrht}-webhooks-celeryconfig.py" srvCfg.webhooks.celeryConfig} \
+                 /run/sourcehut/${srvsrht}-webhooks/celeryconfig.py
+            '';
+            serviceConfig = {
+              Type = "simple";
+              Restart = "always";
+              ExecStart =
+                "${cfg.python}/bin/celery --app ${pkgname}.webhooks worker --hostname ${srvsrht}-webhooks@%%h "
+                + concatStringsSep " " srvCfg.webhooks.extraArgs;
+              # Avoid crashing: os.getloadavg()
+              ProcSubset = mkForce "all";
+            };
+          };
+        })
+
+        (mapAttrs (
+          timerName: timer:
+          (baseService timerName { } (mkMerge [
+            {
+              description = "sourcehut ${timerName} service";
+              after = [
+                "network.target"
+                "${srvsrht}.service"
+              ];
+              serviceConfig = {
+                Type = "oneshot";
+                ExecStart = "${srvCfg.package}/bin/${timerName}";
+              };
+            }
+            (timer.service or { })
+          ]))
+        ) extraTimers)
+
+        (mapAttrs (
+          serviceName: extraService:
+          baseService serviceName { } (mkMerge [
+            {
+              description = "sourcehut ${serviceName} service";
+              # So that extraServices have the PostgreSQL database initialized.
+              after = [ "${srvsrht}.service" ];
+              wantedBy = [ "${srvsrht}.service" ];
+              partOf = [ "${srvsrht}.service" ];
+              serviceConfig = {
+                Type = "simple";
+                Restart = mkDefault "always";
+              };
+            }
+            extraService
+          ])
+        ) extraServices)
+
+        # Work around 'pq: permission denied for schema public' with postgres v15.
+        # See https://github.com/NixOS/nixpkgs/issues/216989
+        # Workaround taken from nixos/forgejo: https://github.com/NixOS/nixpkgs/pull/262741
+        # TODO(to maintainers of sourcehut): please migrate away from this workaround
+        # by migrating away from database name defaults with dots.
+        (lib.mkIf
+          (
+            cfg.postgresql.enable
+            && lib.strings.versionAtLeast config.services.postgresql.package.version "15.0"
+          )
+          {
+            postgresql-setup.postStart = ''
+              psql -tAc 'ALTER DATABASE "${srvCfg.postgresql.database}" OWNER TO "${srvCfg.user}";'
+            '';
+          }
+        )
+      ];
+
+      systemd.timers = mapAttrs (timerName: timer: {
+        description = "sourcehut timer for ${timerName}";
+        wantedBy = [ "timers.target" ];
+        inherit (timer) timerConfig;
+      }) extraTimers;
+    }
+  ]);
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f87c443884c9..9e43c2c836a9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1484,6 +1484,7 @@ in
   solanum = runTest ./solanum.nix;
   sonarr = runTest ./sonarr.nix;
   sonic-server = runTest ./sonic-server.nix;
+  sourcehut = import ./sourcehut { inherit system pkgs; };
   spacecookie = runTest ./spacecookie.nix;
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark { };
   speedtest-tracker = runTest ./speedtest-tracker.nix;
diff --git a/nixos/tests/sourcehut/builds.nix b/nixos/tests/sourcehut/builds.nix
new file mode 100644
index 000000000000..8337a6d660c3
--- /dev/null
+++ b/nixos/tests/sourcehut/builds.nix
@@ -0,0 +1,60 @@
+import ../make-test-python.nix (
+  { pkgs, lib, ... }:
+  let
+    domain = "sourcehut.localdomain";
+  in
+  {
+    name = "sourcehut";
+
+    meta.maintainers = [ ];
+
+    nodes.machine =
+      {
+        config,
+        pkgs,
+        nodes,
+        ...
+      }:
+      {
+        imports = [
+          ./nodes/common.nix
+        ];
+
+        networking.domain = domain;
+        networking.extraHosts = ''
+          ${config.networking.primaryIPAddress} builds.${domain}
+          ${config.networking.primaryIPAddress} meta.${domain}
+        '';
+
+        services.sourcehut = {
+          builds = {
+            enable = true;
+            images = { };
+          };
+
+          settings."builds.sr.ht" = {
+            oauth-client-secret = pkgs.writeText "buildsrht-oauth-client-secret" "2260e9c4d9b8dcedcef642860e0504bc";
+            oauth-client-id = "299db9f9c2013170";
+          };
+        };
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+
+      with subtest("Check whether meta comes up"):
+           machine.wait_for_unit("meta.sr.ht-api.service")
+           machine.wait_for_unit("meta.sr.ht.service")
+           machine.wait_for_unit("meta.sr.ht-webhooks.service")
+           machine.wait_for_open_port(5000)
+           machine.succeed("curl -sL http://localhost:5000 | grep meta.${domain}")
+           machine.succeed("curl -sL http://meta.${domain} | grep meta.${domain}")
+
+      with subtest("Check whether builds comes up"):
+           machine.wait_for_unit("builds.sr.ht.service")
+           machine.wait_for_open_port(5002)
+           machine.succeed("curl -sL http://localhost:5002 | grep builds.${domain}")
+    '';
+  }
+)
diff --git a/nixos/tests/sourcehut/default.nix b/nixos/tests/sourcehut/default.nix
new file mode 100644
index 000000000000..04f1551d70d9
--- /dev/null
+++ b/nixos/tests/sourcehut/default.nix
@@ -0,0 +1,6 @@
+{ system, pkgs, ... }:
+
+{
+  git = import ./git.nix { inherit system pkgs; };
+  builds = import ./builds.nix { inherit system pkgs; };
+}
diff --git a/nixos/tests/sourcehut/git.nix b/nixos/tests/sourcehut/git.nix
new file mode 100644
index 000000000000..b083b5144b42
--- /dev/null
+++ b/nixos/tests/sourcehut/git.nix
@@ -0,0 +1,106 @@
+import ../make-test-python.nix (
+  { pkgs, lib, ... }:
+  let
+    domain = "sourcehut.localdomain";
+  in
+  {
+    name = "sourcehut";
+
+    meta.maintainers = [ ];
+
+    nodes.machine =
+      {
+        config,
+        pkgs,
+        nodes,
+        ...
+      }:
+      {
+        imports = [
+          ./nodes/common.nix
+        ];
+
+        networking.domain = domain;
+        networking.extraHosts = ''
+          ${config.networking.primaryIPAddress} git.${domain}
+          ${config.networking.primaryIPAddress} meta.${domain}
+        '';
+
+        services.sourcehut = {
+          git.enable = true;
+          settings."git.sr.ht" = {
+            oauth-client-secret = pkgs.writeText "gitsrht-oauth-client-secret" "3597288dc2c716e567db5384f493b09d";
+            oauth-client-id = "d07cb713d920702e";
+          };
+        };
+
+        environment.systemPackages = with pkgs; [
+          git
+        ];
+      };
+
+    testScript =
+      let
+        userName = "nixos-test";
+        userPass = "AutoNixosTestPwd";
+        hutConfig = pkgs.writeText "hut-config" ''
+          instance "${domain}" {
+            # Will be replaced at runtime with the generated token
+            access-token "OAUTH-TOKEN"
+          }
+        '';
+        sshConfig = pkgs.writeText "ssh-config" ''
+          Host git.${domain}
+               IdentityFile = ~/.ssh/id_rsa
+        '';
+      in
+      ''
+        start_all()
+        machine.wait_for_unit("multi-user.target")
+        machine.wait_for_unit("sshd.service")
+
+        with subtest("Check whether meta comes up"):
+             machine.wait_for_unit("meta.sr.ht-api.service")
+             machine.wait_for_unit("meta.sr.ht.service")
+             machine.wait_for_unit("meta.sr.ht-webhooks.service")
+             machine.wait_for_open_port(5000)
+             machine.succeed("curl -sL http://localhost:5000 | grep meta.${domain}")
+             machine.succeed("curl -sL http://meta.${domain} | grep meta.${domain}")
+
+        with subtest("Create a new user account and OAuth access key"):
+             machine.succeed("echo ${userPass} | meta.sr.ht-manageuser -ps -e ${userName}@${domain}\
+                              -t USER ${userName}");
+             cmd = "srht-gen-oauth-tok -i ${domain} -q ${userName} ${userPass}"
+             (_, token) = machine.execute("srht-gen-oauth-tok -i ${domain} -q ${userName} ${userPass}")
+             token = token.strip().replace("/", r"\\/") # Escape slashes in token before passing it to sed
+             machine.execute("mkdir -p ~/.config/hut/")
+             machine.execute("sed s/OAUTH-TOKEN/" + token + "/ ${hutConfig} > ~/.config/hut/config")
+
+        with subtest("Check whether git comes up"):
+             machine.wait_for_unit("git.sr.ht-api.service")
+             machine.wait_for_unit("git.sr.ht.service")
+             machine.wait_for_unit("git.sr.ht-webhooks.service")
+             machine.succeed("curl -sL http://git.${domain} | grep git.${domain}")
+
+        with subtest("Add an SSH key for Git access"):
+             machine.execute("ssh-keygen -q -N \"\" -t rsa -f ~/.ssh/id_rsa")
+             machine.execute("cat ${sshConfig} > ~/.ssh/config")
+             machine.succeed("hut meta ssh-key create ~/.ssh/id_rsa.pub")
+
+        with subtest("Create a new repo and push contents to it"):
+             machine.execute("git init test")
+             machine.execute("echo \"Hello world!\" > test/hello.txt")
+             machine.execute("cd test && git add .")
+             machine.execute("cd test && git commit -m \"Initial commit\"")
+             machine.execute("cd test && git tag v0.1")
+             machine.succeed("cd test && git remote add origin git.sr.ht@git.${domain}:~${userName}/test")
+             machine.execute("( echo -n 'git.${domain} '; cat /etc/ssh/ssh_host_ed25519_key.pub ) > ~/.ssh/known_hosts")
+             machine.succeed("hut git create test")
+             machine.succeed("cd test && git push --tags --set-upstream origin master")
+
+        with subtest("Verify that the repo is downloadable and its contents match the original"):
+             machine.succeed("curl https://git.${domain}/~${userName}/test/archive/v0.1.tar.gz | tar -xz")
+             machine.succeed("diff test-v0.1/hello.txt test/hello.txt")
+      '';
+  }
+)
diff --git a/nixos/tests/sourcehut/nodes/common.nix b/nixos/tests/sourcehut/nodes/common.nix
new file mode 100644
index 000000000000..54660a4dade5
--- /dev/null
+++ b/nixos/tests/sourcehut/nodes/common.nix
@@ -0,0 +1,117 @@
+{
+  config,
+  pkgs,
+  nodes,
+  ...
+}:
+let
+  domain = config.networking.domain;
+
+  # Note that wildcard certificates just under the TLD (eg. *.com)
+  # would be rejected by clients like curl.
+  tls-cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
+    openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -days 36500 \
+      -subj '/CN=${domain}' -extensions v3_req \
+      -addext 'subjectAltName = DNS:*.${domain}'
+    install -D -t $out key.pem cert.pem
+  '';
+in
+{
+  # buildsrht needs space
+  virtualisation.diskSize = 4 * 1024;
+  virtualisation.memorySize = 2 * 1024;
+  networking.enableIPv6 = false;
+
+  services.sourcehut = {
+    enable = true;
+    nginx.enable = true;
+    nginx.virtualHost = {
+      forceSSL = true;
+      sslCertificate = "${tls-cert}/cert.pem";
+      sslCertificateKey = "${tls-cert}/key.pem";
+    };
+    postgresql.enable = true;
+    redis.enable = true;
+
+    meta.enable = true;
+
+    settings."sr.ht" = {
+      environment = "production";
+      global-domain = config.networking.domain;
+      service-key = pkgs.writeText "service-key" "8b327279b77e32a3620e2fc9aabce491cc46e7d821fd6713b2a2e650ce114d01";
+      network-key = pkgs.writeText "network-key" "cEEmc30BRBGkgQZcHFksiG7hjc6_dK1XR2Oo5Jb9_nQ=";
+    };
+    settings.webhooks.private-key = pkgs.writeText "webhook-key" "Ra3IjxgFiwG9jxgp4WALQIZw/BMYt30xWiOsqD0J7EA=";
+    settings.mail = {
+      smtp-from = "root+hut@${domain}";
+      # WARNING: take care to keep pgp-privkey outside the Nix store in production,
+      # or use LoadCredentialEncrypted=
+      pgp-privkey = toString (
+        pkgs.writeText "sourcehut.pgp-privkey" ''
+          -----BEGIN PGP PRIVATE KEY BLOCK-----
+
+          lFgEZrFBKRYJKwYBBAHaRw8BAQdAS1Ffiytk0h0z0jfaT3qyiDUV/plVIUwOg1Yr
+          AXP2YmsAAP0W6QMC3G2G41rzCGLeSHeGibor1+XuxvcwUpVdW7ge+BH/tDZuaXhv
+          cy90ZXN0cy9zb3VyY2VodXQgPHJvb3QraHV0QHNvdXJjZWh1dC5sb2NhbGRvbWFp
+          bj6IkwQTFgoAOxYhBMISh2Z08FCi969cq9R2wSP9QF2bBQJmsUEpAhsDBQsJCAcC
+          AiICBhUKCQgLAgQWAgMBAh4HAheAAAoJENR2wSP9QF2b4JMA+wQLdxVcod/ppyvH
+          QguGqqhkpk8KquCddOuFnQVAfHFWAQCK5putVk4mGzsoLTbOJCSGRC4pjEktZawQ
+          MTqJmnOuC5xdBGaxQSkSCisGAQQBl1UBBQEBB0Aed6UYJyighTY+KuPNQ439st3x
+          x04T1j58sx3AnKgYewMBCAcAAP9WLB79HO1zFRqTCnk7GIEWWogMFKVpazeBUNu9
+          h9rzCA2+iHgEGBYKACAWIQTCEodmdPBQovevXKvUdsEj/UBdmwUCZrFBKQIbDAAK
+          CRDUdsEj/UBdmwgJAQDVk/px/pSzqreSeDLzxlb6dOo+N1KcicsJ0akhSJUcvwD9
+          EPhpEDZu/UBKchAutOhWwz+y6pyoF4Vt7XG+jbJQtA4=
+          =KaQc
+          -----END PGP PRIVATE KEY BLOCK-----
+        ''
+      );
+      pgp-pubkey = pkgs.writeText "sourcehut.pgp-pubkey" ''
+        -----BEGIN PGP PUBLIC KEY BLOCK-----
+
+        mDMEZrFBKRYJKwYBBAHaRw8BAQdAS1Ffiytk0h0z0jfaT3qyiDUV/plVIUwOg1Yr
+        AXP2Ymu0Nm5peG9zL3Rlc3RzL3NvdXJjZWh1dCA8cm9vdCtodXRAc291cmNlaHV0
+        LmxvY2FsZG9tYWluPoiTBBMWCgA7FiEEwhKHZnTwUKL3r1yr1HbBI/1AXZsFAmax
+        QSkCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ1HbBI/1AXZvgkwD7
+        BAt3FVyh3+mnK8dCC4aqqGSmTwqq4J1064WdBUB8cVYBAIrmm61WTiYbOygtNs4k
+        JIZELimMSS1lrBAxOomac64LuDgEZrFBKRIKKwYBBAGXVQEFAQEHQB53pRgnKKCF
+        Nj4q481Djf2y3fHHThPWPnyzHcCcqBh7AwEIB4h4BBgWCgAgFiEEwhKHZnTwUKL3
+        r1yr1HbBI/1AXZsFAmaxQSkCGwwACgkQ1HbBI/1AXZsICQEA1ZP6cf6Us6q3kngy
+        88ZW+nTqPjdSnInLCdGpIUiVHL8A/RD4aRA2bv1ASnIQLrToVsM/suqcqBeFbe1x
+        vo2yULQO
+        =luxZ
+        -----END PGP PUBLIC KEY BLOCK-----
+      '';
+      pgp-key-id = "0xC212876674F050A2F7AF5CABD476C123FD405D9B";
+    };
+  };
+
+  networking.firewall.allowedTCPPorts = [
+    80
+    443
+  ];
+  security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
+  services.nginx = {
+    enable = true;
+    recommendedGzipSettings = true;
+    recommendedOptimisation = true;
+    recommendedTlsSettings = true;
+    recommendedProxySettings = true;
+  };
+
+  services.postgresql = {
+    enable = true;
+    enableTCPIP = false;
+    settings.unix_socket_permissions = "0770";
+  };
+
+  services.openssh = {
+    enable = true;
+    settings.PasswordAuthentication = false;
+    settings.PermitRootLogin = "no";
+  };
+
+  environment.systemPackages = with pkgs; [
+    hut # For interacting with the Sourcehut APIs via CLI
+    srht-gen-oauth-tok # To automatically generate user OAuth tokens
+  ];
+}
diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
new file mode 100644
index 000000000000..084585402ffc
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/builds.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  srht,
+  redis,
+  pyyaml,
+  markdown,
+  bleach,
+  python,
+  unzip,
+  pip,
+  pythonOlder,
+  setuptools-scm,
+}:
+let
+  version = "unstable-2026-03-04";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "builds.sr.ht";
+    rev = "901074b3d2e9";
+    hash = "sha256-ufVkP512+QjLyzlcuqBz5wgBmXRgO8YQFELmspyDlB8=";
+  };
+
+  buildsrht-go = buildGoModule (
+    {
+      inherit src;
+      pname = "buildsrht-go";
+      version = "unstable-2026-03-04";
+      vendorHash = "sha256-fuXlfU4qm6ebZDlBh70DN9YWRGinwci2gKCz9D8dDpo=";
+      env.PKGVER = version;
+      subPackages = [
+        "./cmd/api"
+        "./cmd/worker"
+      ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "buildsrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+    redis
+    pyyaml
+    markdown
+    bleach
+  ];
+
+  env = {
+    SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.0";
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib
+    mkdir -p $out/bin/builds.sr.ht
+
+    cp -r images $out/lib
+    cp contrib/submit_image_build $out/bin/builds.sr.ht
+    ln -s ${buildsrht-go}/bin/api $out/bin/builds.sr.ht-api
+    ln -s ${buildsrht-go}/bin/worker $out/bin/builds.sr.ht-worker
+    install -Dm644 schema.sql $out/share/sourcehut/builds.sr.ht-schema.sql
+    make install-share
+  '';
+
+  pythonImportsCheck = [ "buildsrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/builds.sr.ht";
+    description = "Continuous integration service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
new file mode 100644
index 000000000000..65941d2dabdb
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/core.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildPythonPackage,
+  flask,
+  humanize,
+  sqlalchemy,
+  sqlalchemy-utils,
+  psycopg2,
+  markdown,
+  mistletoe,
+  bleach,
+  requests,
+  beautifulsoup4,
+  pygments,
+  cryptography,
+  prometheus-client,
+  redis,
+  celery,
+  html5lib,
+  tinycss2,
+  sassc,
+  pythonOlder,
+  minify,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "srht";
+  version = "0.83.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "core.sr.ht";
+    rev = version;
+    hash = "sha256-BGxELjXRkc4r6dZ/ayd4P7flGmdRiX3FNXgWw+C1EO0=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedNativeBuildInputs = [
+    sassc
+    minify
+  ];
+
+  propagatedBuildInputs = [
+    flask
+    humanize
+    sqlalchemy
+    sqlalchemy-utils
+    psycopg2
+    markdown
+    mistletoe
+    bleach
+    requests
+    beautifulsoup4
+    pygments
+    cryptography
+    prometheus-client
+    redis
+    celery
+    # Used transitively through beautifulsoup4
+    html5lib
+    # Used transitively through bleach.css_sanitizer
+    tinycss2
+  ];
+
+  env = {
+    PREFIX = placeholder "out";
+    PKGVER = version;
+  };
+
+  postInstall = ''
+    make install
+  '';
+
+  pythonImportsCheck = [ "srht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/core.sr.ht";
+    description = "Core modules for sr.ht";
+    license = licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/default.nix b/pkgs/applications/version-management/sourcehut/default.nix
new file mode 100644
index 000000000000..30d572b88b15
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3,
+  callPackage,
+  nixosTests,
+  config,
+}:
+
+# To expose the *srht modules, they have to be a python module so we use `buildPythonModule`
+# Then we expose them through all-packages.nix as an application through `toPythonApplication`
+# https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250688781
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      srht = self.callPackage ./core.nix { };
+
+      buildsrht = self.callPackage ./builds.nix { };
+      gitsrht = self.callPackage ./git.nix { };
+      hubsrht = self.callPackage ./hub.nix { };
+      listssrht = self.callPackage ./lists.nix { };
+      mansrht = self.callPackage ./man.nix { };
+      metasrht = self.callPackage ./meta.nix { };
+      pastesrht = self.callPackage ./paste.nix { };
+      todosrht = self.callPackage ./todo.nix { };
+
+      scmsrht = self.callPackage ./scm.nix { };
+    };
+  };
+in
+with python.pkgs;
+lib.recurseIntoAttrs {
+  inherit python;
+  coresrht = toPythonApplication srht;
+  buildsrht = toPythonApplication buildsrht;
+  gitsrht = toPythonApplication gitsrht;
+  hubsrht = toPythonApplication hubsrht;
+  listssrht = toPythonApplication listssrht;
+  mansrht = toPythonApplication mansrht;
+  metasrht = toPythonApplication metasrht;
+  pagessrht = callPackage ./pages.nix { };
+  pastesrht = toPythonApplication pastesrht;
+  todosrht = toPythonApplication todosrht;
+  passthru.tests = {
+    nixos-sourcehut = nixosTests.sourcehut;
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix b/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
new file mode 100644
index 000000000000..76de32aea78c
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
@@ -0,0 +1,48 @@
+{
+  unzip,
+  gqlgenVersion,
+  generatePaths ? [
+    "./loaders"
+    "./graph"
+  ],
+}:
+let
+  generateCmds = builtins.concatStringsSep "\n" (
+    map (p: "if [ -d ${p} ]; then go generate ${p}; fi") generatePaths
+  );
+in
+{
+  overrideModAttrs = (
+    _: {
+      # Override the main preBuild (which unzips gqlgen) - not needed here.
+      preBuild = "";
+      # Run go generate AFTER go mod download so that gqlgen can execute.
+      # The buildPhase creates an empty vendor/ dir which confuses go commands,
+      # so remove it first and use -mod=mod to allow module resolution via cache.
+      postBuild = ''
+        rm -rf vendor
+        export GOFLAGS=-mod=mod
+        ${generateCmds}
+        unset GOFLAGS
+      '';
+    }
+  );
+
+  # Workaround this error:
+  #   go: git.sr.ht/~emersion/go-emailthreads@v0.0.0-...: module lookup disabled by GOPROXY=off
+  #   tidy failed: go mod tidy failed: exit status 1
+  #   graph/generate.go:10: running "go": exit status 1
+  proxyVendor = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  # Workaround -trimpath in the package derivation:
+  # https://github.com/99designs/gqlgen/issues/1537
+  # This is to give `go generate ./graph` access to gqlgen's *.gotpl files
+  # If it fails, the gqlgenVersion may have to be updated.
+  preBuild = ''
+    unzip ''${GOPROXY#"file://"}/github.com/99designs/gqlgen/@v/v${gqlgenVersion}.zip
+    ${generateCmds}
+    rm -rf github.com
+  '';
+}
diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
new file mode 100644
index 000000000000..c58cbc71ffe9
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/git.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  python,
+  srht,
+  scmsrht,
+  pygit2,
+  pythonOlder,
+  unzip,
+  pip,
+  setuptools-scm,
+}:
+let
+  version = "0.96.4";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "git.sr.ht";
+    rev = version;
+    hash = "sha256-puSuEl7Y4WZfi+sjcHGGTqFOUr8Em0EtAf70HXW/mOQ=";
+  };
+
+  gitsrht-go = buildGoModule (
+    {
+      inherit src version;
+      pname = "gitsrht-go";
+      vendorHash = "sha256-GSRHC2k5pe5isZGMlbtINexhQ1Nj0x9+9caIPVp0qmE=";
+      env.PKGVER = version;
+      subPackages = [
+        "./cmd/api"
+        "./cmd/shell"
+        "./cmd/http-clone"
+        "./cmd/update-hook"
+      ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "gitsrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+    scmsrht
+    pygit2
+  ];
+
+  env = {
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${gitsrht-go}/bin/api $out/bin/git.sr.ht-api
+    ln -s ${gitsrht-go}/bin/shell $out/bin/git.sr.ht-shell
+    ln -s ${gitsrht-go}/bin/http-clone $out/bin/git.sr.ht-http-clone
+    ln -s ${gitsrht-go}/bin/update-hook $out/bin/git.sr.ht-update-hook
+    install -Dm644 schema.sql $out/share/sourcehut/git.sr.ht-schema.sql
+    make PREFIX=$out install-share
+  '';
+
+  pythonImportsCheck = [ "gitsrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/git.sr.ht";
+    description = "Git repository hosting service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/hub.nix b/pkgs/applications/version-management/sourcehut/hub.nix
new file mode 100644
index 000000000000..9be55f63b28e
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/hub.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  python,
+  srht,
+  setuptools-scm,
+  pip,
+  pythonOlder,
+  unzip,
+}:
+
+let
+  version = "0.27.5";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hub.sr.ht";
+    rev = version;
+    hash = "sha256-UhRQ4CLO2E7HYVDeXKd2+TXIVrWWkhreNOpcAiib0EY=";
+  };
+
+  hubsrht-api = buildGoModule (
+    {
+      inherit src version;
+      pname = "hubsrht-api";
+      vendorHash = "sha256-wLNNMbzSm++pK868WeUvQSYM1C9apWf4VEhoGq8rH/0=";
+      env.PKGVER = version;
+      subPackages = [ "./api" ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "hubsrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+  ];
+
+  env = {
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${hubsrht-api}/bin/api $out/bin/hub.sr.ht-api
+    install -Dm644 schema.sql $out/share/sourcehut/hub.sr.ht-schema.sql
+    make install-share
+  '';
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "hubsrht"
+  ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/hub.sr.ht";
+    description = "Project hub service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/lists.nix b/pkgs/applications/version-management/sourcehut/lists.nix
new file mode 100644
index 000000000000..1886c3c59438
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/lists.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  srht,
+  pygit2,
+  python,
+  unzip,
+  pip,
+  pythonOlder,
+  setuptools-scm,
+}:
+
+let
+  version = "0.70.4";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "lists.sr.ht";
+    rev = version;
+    hash = "sha256-d7JQ0apJnJar8Sk+A7NOa3ppBsqGlE1CySLxfiLIa0M=";
+  };
+
+  listssrht-go = buildGoModule (
+    {
+      inherit src version;
+      pname = "listssrht-go";
+      vendorHash = "sha256-sk87Sokb/UQ+k/qojLGNaFdhYMpsOYox7fI5clZa/Hc=";
+      env.PKGVER = version;
+      subPackages = [
+        "./api"
+        "./ingress"
+      ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "listssrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+    pygit2
+  ];
+
+  env = {
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${listssrht-go}/bin/api $out/bin/lists.sr.ht-api
+    ln -s ${listssrht-go}/bin/ingress $out/bin/lists.sr.ht-ingress
+    install -Dm644 schema.sql $out/share/sourcehut/lists.sr.ht-schema.sql
+    make install-share
+  '';
+
+  pythonImportsCheck = [ "listssrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/lists.sr.ht";
+    description = "Mailing list service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/man.nix b/pkgs/applications/version-management/sourcehut/man.nix
new file mode 100644
index 000000000000..a163707791f8
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/man.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  srht,
+  python,
+  unzip,
+  pip,
+  pythonOlder,
+  setuptools-scm,
+}:
+
+let
+  version = "unstable-2026-02-24";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "man.sr.ht";
+    rev = "882bf816e1c3";
+    hash = "sha256-Fxd7NiOg96PutzeR66L1/0fow1qsa9em5h7XTaLS6Ds=";
+  };
+
+  mansrht-api = buildGoModule (
+    {
+      inherit src;
+      pname = "mansrht-api";
+      version = "unstable-2026-02-24";
+      vendorHash = "sha256-fZol10ZwnGj3jgybMeahX6AXAGO8ovxd9plgfM8ctGo=";
+      env.PKGVER = version;
+      subPackages = [ "./cmd/api" ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "mansrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+  ];
+
+  env = {
+    SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.0";
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${mansrht-api}/bin/api $out/bin/man.sr.ht-api
+    install -Dm644 schema.sql $out/share/sourcehut/man.sr.ht-schema.sql
+    make install-share
+  '';
+
+  pythonImportsCheck = [ "mansrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/man.sr.ht";
+    description = "Wiki service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
new file mode 100644
index 000000000000..1914615df863
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/meta.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildPythonPackage,
+  buildGoModule,
+  bcrypt,
+  dnspython,
+  httpx,
+  prometheus-client,
+  pydantic,
+  qrcode,
+  redis,
+  srht,
+  zxcvbn,
+  python,
+  unzip,
+  pip,
+  pythonOlder,
+  setuptools-scm,
+}:
+let
+  version = "0.87.1";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "meta.sr.ht";
+    rev = version;
+    hash = "sha256-xy71cX5du5RJMMFwXxwK233NzWtPV2OeT5ld4bnvNbI=";
+  };
+
+  metasrht-api = buildGoModule (
+    {
+      inherit src version;
+      pname = "metasrht-api";
+      vendorHash = "sha256-E5GcjSrY5wpTsdc+vFNKmvaeivXrRJRLsrUye7mHS78=";
+      env.PKGVER = version;
+      subPackages = [ "./cmd/api" ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  pname = "metasrht";
+  inherit version src;
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    bcrypt
+    dnspython
+    httpx
+    prometheus-client
+    pydantic
+    qrcode
+    redis
+    srht
+    zxcvbn
+  ];
+
+  env = {
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${metasrht-api}/bin/api $out/bin/meta.sr.ht-api
+    install -Dm644 schema.sql $out/share/sourcehut/meta.sr.ht-schema.sql
+    make install-share
+  '';
+
+  pythonImportsCheck = [ "metasrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/meta.sr.ht";
+    description = "Account management service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
new file mode 100644
index 000000000000..99195996d957
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/pages.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  unzip,
+}:
+
+buildGoModule (
+  rec {
+    pname = "pagessrht";
+    version = "0.17.12";
+
+    src = fetchFromSourcehut {
+      owner = "~sircmpwn";
+      repo = "pages.sr.ht";
+      rev = version;
+      hash = "sha256-TUrCi5tw5mGp49hXru3jq8F17TPdAgttYDmV0WjwlWM=";
+    };
+
+    postPatch = ''
+      substituteInPlace Makefile \
+        --replace-fail "all: all-bin all-share" ""
+    '';
+
+    vendorHash = "sha256-AgcIXS1n3eJlt+vS9H4J0RATVhPC/2BmSVK6q+ALPvU=";
+
+    subPackages = [
+      "./cmd/pages.sr.ht"
+      "./cmd/daily"
+    ];
+
+    postInstall = ''
+      mkdir -p $out/share/sql/
+      cp -r -t $out/share/sql/ schema.sql migrations
+    '';
+
+    meta = with lib; {
+      homepage = "https://git.sr.ht/~sircmpwn/pages.sr.ht";
+      description = "Web hosting service for the sr.ht network";
+      mainProgram = "pages.sr.ht";
+      license = licenses.agpl3Only;
+      maintainers = [ ];
+    };
+  }
+  // import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+  }
+)
diff --git a/pkgs/applications/version-management/sourcehut/paste.nix b/pkgs/applications/version-management/sourcehut/paste.nix
new file mode 100644
index 000000000000..4929afa68396
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/paste.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  srht,
+  pip,
+  pyyaml,
+  python,
+  pythonOlder,
+  setuptools-scm,
+  unzip,
+}:
+
+let
+  version = "unstable-2026-01-27";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "paste.sr.ht";
+    rev = "342eb3fd38a9";
+    hash = "sha256-stoIIAXWvtrSnAICehLeEbCYQBkRM6qsd0Pt4RjM9E8=";
+  };
+
+  pastesrht-api = buildGoModule (
+    {
+      inherit src;
+      pname = "pastesrht-api";
+      version = "unstable-2026-01-27";
+      vendorHash = "sha256-xrX3pN9xEAeAOP2mom8WrdsnwDR+UO2TWUPl+B23vWc=";
+      env.PKGVER = version;
+      subPackages = [ "./cmd/api" ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "pastesrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    pip
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+    pyyaml
+  ];
+
+  env = {
+    SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.0";
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${pastesrht-api}/bin/api $out/bin/paste.sr.ht-api
+    make install-share
+  '';
+
+  pythonImportsCheck = [ "pastesrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/paste.sr.ht";
+    description = "Ad-hoc text file hosting service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/scm.nix b/pkgs/applications/version-management/sourcehut/scm.nix
new file mode 100644
index 000000000000..9f390e86f263
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/scm.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildPythonPackage,
+  srht,
+  pythonOlder,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "scmsrht";
+  version = "unstable-2025-09-17";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "scm.sr.ht";
+    rev = "07aa1944a2c6";
+    hash = "sha256-2VNJy5mNMsg6XHrrq+/qimF7hywbVlbmZZX6HebNnos=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+  ];
+
+  env = {
+    SETUPTOOLS_SCM_PRETEND_VERSION = "0.0.0";
+    PKGVER = version;
+  };
+
+  pythonImportsCheck = [ "scmsrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/scm.sr.ht";
+    description = "Shared support code for sr.ht source control services";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
new file mode 100644
index 000000000000..ce2c6bdd650d
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/todo.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  buildPythonPackage,
+  srht,
+  python,
+  unzip,
+  pythonOlder,
+  setuptools-scm,
+}:
+
+let
+  version = "0.84.2";
+  gqlgen = import ./fix-gqlgen-trimpath.nix {
+    inherit unzip;
+    gqlgenVersion = "0.17.64";
+    generatePaths = [
+      "./api/loaders"
+      "./api/graph"
+    ];
+  };
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "todo.sr.ht";
+    rev = version;
+    hash = "sha256-KKyUaKdGtQomWDxwdViTi3MiXLwmFCDvBX+M9nVpt9A=";
+  };
+
+  todosrht-api = buildGoModule (
+    {
+      inherit src version;
+      pname = "todosrht-api";
+      vendorHash = "sha256-kPi5iX+dX1jHoPt4tSFwtVkwg/2+LMJUNVtGCtBle8Q=";
+      env.PKGVER = version;
+      subPackages = [ "./cmd/api" ];
+    }
+    // gqlgen
+  );
+in
+buildPythonPackage rec {
+  inherit src version;
+  pname = "todosrht";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    srht
+  ];
+
+  env = {
+    PKGVER = version;
+    SRHT_PATH = "${srht}/${python.sitePackages}/srht";
+    PREFIX = placeholder "out";
+  };
+
+  postBuild = ''
+    make SASSC_INCLUDE=-I${srht}/share/sourcehut/scss/ all-share
+  '';
+
+  postInstall = ''
+    ln -s ${todosrht-api}/bin/api $out/bin/todo.sr.ht-api
+    install -Dm644 schema.sql $out/share/sourcehut/todo.sr.ht-schema.sql
+    make install-share
+  '';
+
+  pythonImportsCheck = [ "todosrht" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/todo.sr.ht";
+    description = "Ticket tracking service for the sr.ht network";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/version-management/sourcehut/update.sh b/pkgs/applications/version-management/sourcehut/update.sh
new file mode 100755
index 000000000000..ee5ccba1c508
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/update.sh
@@ -0,0 +1,88 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p gnused git common-updater-scripts
+set -eux -o pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
+root=../../../..
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT
+
+attr_path() {
+  case "$1" in
+    pagessrht) printf "sourcehut.$1";;
+    *) printf "sourcehut.python.pkgs.$1";;
+  esac
+}
+
+default() {
+  local p="$(attr_path "$1")"
+  (cd "$root" && nix-instantiate --eval --strict -A $p.meta.position | sed -re 's/^"(.*):[0-9]+"$/\1/')
+}
+
+version() {
+  local p="$(attr_path "$1")"
+  (cd "$root" && nix-instantiate --eval --strict -A $p.version | tr -d '"')
+}
+
+src_url() {
+  local p="$(attr_path "$1")"
+  nix-instantiate --eval --strict --expr " with import $root {}; let src = $p.drvAttrs.src; in src.meta.homepage" | tr -d '"'
+}
+
+get_latest_version() {
+  src="$(src_url "$1")"
+  rm -rf "$tmp"
+  git clone "$src" "$tmp" >/dev/null
+  printf "%s %s\n" \
+      "$(cd "$tmp" && git describe "$(git rev-list --tags --max-count=1)")" \
+      "$(cd "$tmp" && sed -ne 's/^\s*github\.com\/99designs\/gqlgen v\(.*\)$/\1/p' go.mod)"
+}
+
+update_version() {
+  default_nix="$(default "$1")"
+  oldVersion="$(version "$1")"
+  read -r version gqlgen_ver < <(get_latest_version "$1")
+  local p="$(attr_path "$1")"
+
+  (cd "$root" && update-source-version "$p" "$version")
+
+  # update `gqlgenVersion` if necessary
+  old_gqlgen_ver="$(sed -ne 's/^.*gqlgenVersion = "\(.*\)".*$/\1/p' "$default_nix")"
+  sed -ri "s|gqlgenVersion = \"$old_gqlgen_ver\";|gqlgenVersion = \"$gqlgen_ver\";|w /dev/stdout" "$default_nix"
+
+  # Update vendorHash of Go modules
+  retry=true
+  while "$retry"; do
+    retry=false;
+    exec < <(exec nix -L build -f "$root" sourcehut.python.pkgs."$1" 2>&1)
+    while IFS=' :' read -r origin hash; do
+      case "$origin" in
+        (expected|specified) oldHash="$hash";;
+        (got) sed -i "s|$oldHash|$hash|" "$default_nix"; retry=true; break;;
+        (*) printf >&2 "%s\n" "$origin${hash:+:$hash}"
+      esac
+    done
+  done
+
+  if [ "$oldVersion" != "$version" ] || [ "$old_gqlgen_ver" != "$gqlgen_ver" ]; then
+    git add "$default_nix"
+    git commit -m "sourcehut.$1: $oldVersion -> $version"
+  fi
+}
+
+if [ $# -gt 0 ]; then
+  services=("$@")
+else
+  # Beware that some packages must be updated before others,
+  # eg. buildsrht must be updated before gitsrht,
+  # otherwise this script would enter an infinite loop
+  # because the reported $oldHash to be changed
+  # may not actually be in $default_nix
+  # but in the file of one of its dependencies.
+  services=( "srht" "scmsrht" "buildsrht" "gitsrht" "hubsrht" "listssrht" "mansrht"
+             "metasrht" "pagessrht" "pastesrht" "todosrht" )
+fi
+
+for service in "${services[@]}"; do
+  update_version "$service"
+done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c19c4fc63eb1..2a7782168f95 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1833,7 +1833,6 @@ mapAliases {
   sourceHanSerifPackages.korean = throw "'sourceHanSerifPackages.korean' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
   sourceHanSerifPackages.simplified-chinese = throw "'sourceHanSerifPackages.simplified-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
   sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
-  sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
   SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
   space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
   spacefm = throw "spacefm was dropped since it was unmaintained upstream."; # Added 2026-01-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cec6f9074e6e..63588e1ea705 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1158,6 +1158,8 @@ with pkgs;
     libsForQt5.callPackage ../applications/version-management/svn-all-fast-export
       { };
 
+  sourcehut = callPackage ../applications/version-management/sourcehut { };
+
   svn2git = callPackage ../applications/version-management/svn2git {
     git = gitSVN;
   };

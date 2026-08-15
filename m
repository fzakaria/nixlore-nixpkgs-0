From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfixtools: remove
Date: Sat, 15 Aug 2026 20:29:21 +0000
Message-ID: <553098.patch.38d99397932d@nixpkgs.nixlore.dev>
In-Reply-To: <553098@nixpkgs.nixlore.dev>
References: <553098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553098/commits/38d99397932d3e216e74b16bae90b1692a86d63b
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as discussed in #532824, upstream has not made any changes in a
decade, there is no nixpkgs maintainer with sufficient knowledge of C
to update this package to use pcre2 (#356387), and postsrsd provides a
ready alternative that is currently maintained.
---
 .../manual/release-notes/rl-2511.section.md   |  2 +-
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  3 +
 nixos/modules/services/mail/pfix-srsd.nix     | 81 ------------------
 nixos/modules/services/mail/postfix.nix       |  1 -
 .../0001-Fix-build-with-unbound-1.6.1.patch   | 54 ------------
 pkgs/by-name/pf/pfixtools/package.nix         | 84 -------------------
 8 files changed, 6 insertions(+), 222 deletions(-)
 delete mode 100644 nixos/modules/services/mail/pfix-srsd.nix
 delete mode 100644 pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch
 delete mode 100644 pkgs/by-name/pf/pfixtools/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 73f460d97369..205d025cc4c0 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -464,7 +464,7 @@
 
 - `services.pds` has been renamed to `services.bluesky-pds`.
 
-- `services.pfix-srsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.pfix-srsd.configurePostfix](#opt-services.pfix-srsd.configurePostfix) option.
+- `services.pfix-srsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the `services.pfix-srsd.configurePostfix` option.
 
 - `services.postsrsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.postsrsd.configurePostfix](#opt-services.postsrsd.configurePostfix) option.
 
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 6fcf94a99438..fc5cb0bae7d9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -172,6 +172,8 @@
 
 - `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
+- `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2.  `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
+
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
 - `slskd` has been updated to v0.25.0, which renames the `global` option to `transfers`. Please review the [changelog](https://github.com/slskd/slskd/releases#release-0.25.0).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7faed3befa22..70ab34e6cb51 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -801,7 +801,6 @@
   ./services/mail/offlineimap.nix
   ./services/mail/opendkim.nix
   ./services/mail/opensmtpd.nix
-  ./services/mail/pfix-srsd.nix
   ./services/mail/postfix-tlspol.nix
   ./services/mail/postfix.nix
   ./services/mail/postgrey.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 762526f4d338..b382b9ee717c 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -320,6 +320,9 @@ in
       The Javascript version of Parsoid configured through this module does not work with modern MediaWiki versions,
       and has been deprecated by upstream, so it has been removed. MediaWiki comes with a new PHP-based parser built-in, so there is no need for this module.
     '')
+    (mkRemovedOptionModule [ "services" "pfix-srsd" ] ''
+      The pfixtools project is dormant and does not support pcre2.  `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
+    '')
     (mkRemovedOptionModule [ "services" "pingvin-share" ] ''
       The `pingvin-share.backend` package was broken and the project was archived upstream, so it was removed from nixpkgs.
     '')
diff --git a/nixos/modules/services/mail/pfix-srsd.nix b/nixos/modules/services/mail/pfix-srsd.nix
deleted file mode 100644
index be77cacd01f3..000000000000
--- a/nixos/modules/services/mail/pfix-srsd.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.services.pfix-srsd;
-in
-{
-
-  ###### interface
-
-  options = {
-
-    services.pfix-srsd = {
-      enable = lib.mkOption {
-        default = false;
-        type = lib.types.bool;
-        description = "Whether to run the postfix sender rewriting scheme daemon.";
-      };
-
-      domain = lib.mkOption {
-        description = "The domain for which to enable srs";
-        type = lib.types.str;
-        example = "example.com";
-      };
-
-      secretsFile = lib.mkOption {
-        description = ''
-          The secret data used to encode the SRS address.
-          to generate, use a command like:
-          `for n in $(seq 5); do dd if=/dev/urandom count=1 bs=1024 status=none | sha256sum | sed 's/  -$//' | sed 's/^/          /'; done`
-        '';
-        type = lib.types.path;
-        default = "/var/lib/pfix-srsd/secrets";
-      };
-
-      configurePostfix = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = ''
-          Whether to configure the required settings to use pfix-srsd in the local Postfix instance.
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = lib.mkMerge [
-    (lib.mkIf (cfg.enable && cfg.configurePostfix && config.services.postfix.enable) {
-      services.postfix.settings.main = {
-        sender_canonical_maps = [ "tcp:127.0.0.1:10001" ];
-        sender_canonical_classes = [ "envelope_sender" ];
-        recipient_canonical_maps = [ "tcp:127.0.0.1:10002" ];
-        recipient_canonical_classes = [ "envelope_recipient" ];
-      };
-    })
-
-    (lib.mkIf cfg.enable {
-      environment = {
-        systemPackages = [ pkgs.pfixtools ];
-      };
-
-      systemd.services.pfix-srsd = {
-        description = "Postfix sender rewriting scheme daemon";
-        before = [ "postfix.service" ];
-        #note that we use requires rather than wants because postfix
-        #is unable to process (almost) all mail without srsd
-        requiredBy = [ "postfix.service" ];
-        serviceConfig = {
-          Type = "forking";
-          PIDFile = "/run/pfix-srsd.pid";
-          ExecStart = "${pkgs.pfixtools}/bin/pfix-srsd -p /run/pfix-srsd.pid -I ${config.services.pfix-srsd.domain} ${config.services.pfix-srsd.secretsFile}";
-        };
-      };
-    })
-  ];
-}
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 7839796f1a91..7a11a332a5af 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -1296,6 +1296,5 @@ in
       [ "services" "postfix" "settings" "main" "smtp_tls_security_level" ]
       (config: lib.mkIf config.services.postfix.useDane "dane")
     )
-    (lib.mkRenamedOptionModule [ "services" "postfix" "useSrs" ] [ "services" "pfix-srsd" "enable" ])
   ];
 }
diff --git a/pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch b/pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch
deleted file mode 100644
index 5de22573ea33..000000000000
--- a/pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From bf269dda3c81bb9eaa244b3015d426de38c85ccf Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Carles=20Pag=C3=A8s?= <page@ruiec.cat>
-Date: Fri, 3 Mar 2017 09:59:09 +0100
-Subject: [PATCH] Fix build with unbound 1.6.1
-
-From their changelog: Fix to rename ub_callback_t to ub_callback_type, because POSIX reserves _t typedefs
----
- postlicyd/dns.c       | 2 +-
- postlicyd/dns.h       | 2 +-
- postlicyd/spf-proto.c | 2 +-
- 3 files changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/postlicyd/dns.c b/postlicyd/dns.c
-index d8409c2..97f1c4d 100644
---- a/postlicyd/dns.c
-+++ b/postlicyd/dns.c
-@@ -123,7 +123,7 @@ static int dns_handler(client_t *event, void *config)
- }
- 
- bool dns_resolve(const char *hostname, dns_rrtype_t type,
--                 ub_callback_t callback, void *data)
-+                 ub_callback_type callback, void *data)
- {
-     if (_G.ctx == NULL) {
-         _G.ctx = ub_ctx_create();
-diff --git a/postlicyd/dns.h b/postlicyd/dns.h
-index d84de3b..905b924 100644
---- a/postlicyd/dns.h
-+++ b/postlicyd/dns.h
-@@ -89,7 +89,7 @@ typedef void (*dns_result_callback_f)(dns_result_t *result, void *data);
-  */
- __attribute__((nonnull(1,3,4)))
- bool dns_resolve(const char *hostname, dns_rrtype_t type,
--                 ub_callback_t callback, void *data);
-+                 ub_callback_type callback, void *data);
- 
- /** Fetch the DNS record of the given type.
-  */
-diff --git a/postlicyd/spf-proto.c b/postlicyd/spf-proto.c
-index 31cb0a5..79a2d83 100644
---- a/postlicyd/spf-proto.c
-+++ b/postlicyd/spf-proto.c
-@@ -279,7 +279,7 @@ static bool spf_validate_domain(const char* restrict domain)
- }
- 
- static bool spf_query(spf_t *spf, const char* query, dns_rrtype_t rtype,
--                      ub_callback_t cb)
-+                      ub_callback_type cb)
- {
-     buffer_reset(&_G.query_buffer);
-     buffer_addstr(&_G.query_buffer, query);
--- 
-2.12.0
-
diff --git a/pkgs/by-name/pf/pfixtools/package.nix b/pkgs/by-name/pf/pfixtools/package.nix
deleted file mode 100644
index 910df7af3da1..000000000000
--- a/pkgs/by-name/pf/pfixtools/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  git,
-  gperf,
-  pcre,
-  unbound,
-  libev,
-  tokyocabinet,
-  pkg-config,
-  bash,
-  libsrs2,
-}:
-
-let
-  version = "0.9";
-
-  pfixtoolsSrc = fetchFromGitHub {
-    owner = "Fruneau";
-    repo = "pfixtools";
-    rev = "pfixtools-${version}";
-    sha256 = "1vmbrw686f41n6xfjphfshn96vl07ynvnsyjdw9yfn9bfnldcjcq";
-  };
-
-  srcRoot = pfixtoolsSrc.name;
-
-  libCommonSrc = fetchFromGitHub {
-    owner = "Fruneau";
-    repo = "libcommon";
-    rev = "b07e6bdea3d24748e0d39783d7d817096d10cc67";
-    sha256 = "14fxldp29j4vmfmhfgwwi37pj8cz0flm1aykkxlbgakz92d4pm35";
-  };
-
-in
-
-stdenv.mkDerivation {
-  pname = "pfixtools";
-  inherit version;
-
-  src = pfixtoolsSrc;
-
-  patches = [ ./0001-Fix-build-with-unbound-1.6.1.patch ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    git
-    gperf
-    pcre
-    unbound
-    libev
-    tokyocabinet
-    bash
-    libsrs2
-  ];
-
-  postUnpack = ''
-    cp -Rp ${libCommonSrc}/* ${srcRoot}/common;
-    chmod -R +w ${srcRoot}/common;
-  '';
-
-  postPatch = ''
-    substituteInPlace postlicyd/policy_tokens.sh \
-                      --replace /bin/bash ${bash}/bin/bash;
-
-    substituteInPlace postlicyd/*_tokens.sh \
-      --replace "unsigned int" "size_t"
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=nonnull-compare -Wno-error=format-truncation";
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "prefix="
-  ];
-
-  meta = {
-    description = "Collection of postfix-related tools";
-    license = lib.licenses.bsd3;
-    homepage = "https://github.com/Fruneau/pfixtools";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jerith666 ];
-  };
-}

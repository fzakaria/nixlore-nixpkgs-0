From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] collectd: remove varnish plugin support
Date: Tue, 13 Oct 2026 06:27:24 +0000
Message-ID: <573506.patch.c09424a1ac44@nixpkgs.nixlore.dev>
In-Reply-To: <573506@nixpkgs.nixlore.dev>
References: <573506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573506/commits/c09424a1ac44dba5c955fb9a78c6d41d26abab49
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

varnish 8.0. is EOL and removed. There is no replacement support for
vinyl-cache.
---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/by-name/co/collectd/plugins.nix | 5 -----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ca55c9aecfd4..963706154b3f 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -127,6 +127,8 @@
 
 - `uhttpmock` providing 0.0 ABI was removed. `uhttpmock_1_0` providing 1.0 ABI was renamed to `uhttpmock` and `uhttpmock_1_0` was kept as an alias.
 
+- `collectd`'s varnish plugin support has been removed, as `varnish` has been removed in favor of `vinyl-cache`.
+
 - `himalaya` has been updated from `v1.2.0` to `v2.0.0`, which introduces breaking changes. See the [release notes](https://github.com/pimalaya/himalaya/releases/tag/v2.0.0) and the [migration guide](https://github.com/pimalaya/himalaya/blob/master/MIGRATION.md).
 
 - `proton-cli` has been updated from `2.2.3` to `3.4.0`, and installs its command as `proton`, with `proton-cli` kept beside it as a symlink.
diff --git a/pkgs/by-name/co/collectd/plugins.nix b/pkgs/by-name/co/collectd/plugins.nix
index b871112d14bf..6b84d343a760 100644
--- a/pkgs/by-name/co/collectd/plugins.nix
+++ b/pkgs/by-name/co/collectd/plugins.nix
@@ -39,7 +39,6 @@
   riemann_c_client,
   rrdtool,
   udev,
-  varnish,
   xen,
   yajl,
   # Defaults to `null` for all supported plugins (except xen, which is marked as
@@ -144,10 +143,6 @@ let
     ];
     snmp.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ net-snmp ];
     snmp_agent.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ net-snmp ];
-    varnish.buildInputs = [
-      curl
-      varnish
-    ];
     virt.buildInputs = [
       libvirt
       libxml2

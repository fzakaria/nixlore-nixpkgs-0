From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] openvswitch: allow read-only server config
Date: Fri, 25 Sep 2026 02:37:33 +0000
Message-ID: <566699.patch.d168798597a2@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/d168798597a2c7442c516b2da844cae0ba40f56c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ovsdb-server only reads --config-file and rejects attempts to modify
it through unixctl. Open the file read-only so immutable configurations
from the Nix store can be used directly.

The OVN module added in subsequent commits uses these configurations.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/op/openvswitch/package.nix               |  3 +++
 .../patches/allow-read-only-server-config.patch       | 11 +++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/op/openvswitch/patches/allow-read-only-server-config.patch

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 85541ae0868f..da0966aa6832 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -48,9 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
     "tools"
   ];
 
+  # Vendor Patchwork patches; the site is often unavailable.
   patches = [
     # 8: vsctl-bashcomp - argument completion FAILED (completion.at:664)
     ./patches/disable-bash-arg-completion-test.patch
+    # https://patchwork.ozlabs.org/project/openvswitch/patch/20260927232339.33508-1-ihar.hrachyshka@gmail.com/
+    ./patches/allow-read-only-server-config.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/op/openvswitch/patches/allow-read-only-server-config.patch b/pkgs/by-name/op/openvswitch/patches/allow-read-only-server-config.patch
new file mode 100644
index 000000000000..641a5a703099
--- /dev/null
+++ b/pkgs/by-name/op/openvswitch/patches/allow-read-only-server-config.patch
@@ -0,0 +1,11 @@
+diff --git a/ovsdb/ovsdb-server.c b/ovsdb/ovsdb-server.c
+index 960f29048..49026768b 100644
+--- a/ovsdb/ovsdb-server.c
++++ b/ovsdb/ovsdb-server.c
+@@ -644,5 +644,5 @@ reconfigure_ovsdb_server(struct server_config *server_config)
+     if (config_file_path) {
+-        file = fopen(config_file_path, "r+b");
++        file = fopen(config_file_path, "rb");
+         if (!file) {
+             VLOG_ERR("failed to open configuration file '%s': %s",
+                      config_file_path, ovs_strerror(errno));
